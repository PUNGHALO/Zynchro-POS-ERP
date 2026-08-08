from django.shortcuts import render, redirect, get_object_or_404
from django.utils import timezone
from .models import Platillo, Mesa, Empleado, Comanda, DetalleComanda, Categoria, Turno, CorteCaja
from datetime import timedelta
from django.http import HttpResponse
import openpyxl
from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import letter
from channels.layers import get_channel_layer
from asgiref.sync import async_to_sync
import os
from django.conf import settings
from django.http import FileResponse
import platform
import django
from django.db import connection
from django.contrib import messages
from django.db.models import Q


# modulo 1: autenticacion y seguridad

def login_empleado(request):
    error = None

    if request.method == 'POST':
        pin = request.POST.get('pin', '').strip()

        if not pin:
            error = "por favor, ingresa un pin valido."
        else:
            try:
                empleado = Empleado.objects.get(pin_acceso=pin, activo=True)

                request.session['empleado_id'] = empleado.id
                request.session['empleado_nombre'] = empleado.nombre
                request.session['empleado_rol'] = empleado.rol

                # Prevención del Turno Zombie
                turno_abierto = Turno.objects.filter(empleado=empleado, hora_salida__isnull=True).first()
                ahora = timezone.now()

                if turno_abierto:
                    # Si el turno es de ayer (cerró la pestaña sin cerrar sesión)
                    if turno_abierto.hora_entrada.date() < ahora.date():
                        # Le cerramos el turno de ayer a las 11:59 PM
                        turno_abierto.hora_salida = turno_abierto.hora_entrada.replace(hour=23, minute=59, second=59)
                        turno_abierto.save()
                        # Le abrimos su turno nuevo de hoy
                        Turno.objects.create(empleado=empleado, hora_entrada=ahora)
                else:
                    # Si no tenía turnos abiertos, le creamos uno normal
                    Turno.objects.create(empleado=empleado, hora_entrada=ahora)

                if empleado.rol == 'ADMIN': return redirect('inicio')
                elif empleado.rol == 'TECNICO': return redirect('panel_tecnico')
                elif empleado.rol == 'MESERO': return redirect('mesas')
                elif empleado.rol == 'COCINERO': return redirect('cocina')
                elif empleado.rol == 'CAJERO': return redirect('caja')

            except Empleado.DoesNotExist:
                error = "pin incorrecto. acceso denegado."
            except Empleado.MultipleObjectsReturned:
                error = "error critico: pin duplicado. contacte a soporte."
    else:
        if 'empleado_rol' in request.session:
            rol = request.session['empleado_rol']
            if rol == 'ADMIN': return redirect('inicio')
            elif rol == 'TECNICO': return redirect('panel_tecnico')
            elif rol == 'MESERO': return redirect('mesas')
            elif rol == 'COCINERO': return redirect('cocina')
            elif rol == 'CAJERO': return redirect('caja')

    return render(request, 'restaurante/login.html', {'error': error})


def logout_empleado(request):
    empleado_id = request.session.get('empleado_id')

    # le checamos la salida del turno justo cuando cierra sesion
    if empleado_id:
        turno_abierto = Turno.objects.filter(empleado_id=empleado_id, hora_salida__isnull=True).first()
        if turno_abierto:
            turno_abierto.hora_salida = timezone.now()
            turno_abierto.save()

    # matamos la sesion del navegador
    request.session.flush()
    return redirect('login')


# modulo 2: seccion administrativa

def pantalla_inicio(request):
    # sacamos a cualquiera que no sea admin
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')

    platillos = Platillo.objects.all().order_by('categoria__nombre', 'nombre')
    filtro = request.GET.get('filtro', 'hoy')
    hoy = timezone.localtime(timezone.now())
    comandas_pagadas = Comanda.objects.filter(estado='PAGADA')

    # para cambiar las graficas segun lo que elija el jefe
    if filtro == 'hoy':
        comandas_pagadas = comandas_pagadas.filter(fecha_creacion__date=hoy.date())
        titulo_filtro = "corte de hoy"
    elif filtro == 'semana':
        comandas_pagadas = comandas_pagadas.filter(fecha_creacion__gte=hoy - timedelta(days=7))
        titulo_filtro = "ultimos 7 dias"
    elif filtro == 'mes':
        comandas_pagadas = comandas_pagadas.filter(fecha_creacion__gte=hoy - timedelta(days=30))
        titulo_filtro = "ultimos 30 dias"
    elif filtro == 'anio':
        comandas_pagadas = comandas_pagadas.filter(fecha_creacion__gte=hoy - timedelta(days=365))
        titulo_filtro = "ultimo año"
    else:
        titulo_filtro = "historico total"

    # calculamos el billete puro y duro
    ingreso_calculado = sum(
        sum(d.cantidad * d.platillo.precio for d in comanda.detallecomanda_set.all())
        for comanda in comandas_pagadas
    )
    total_ordenes = comandas_pagadas.count()
    stock_critico = Platillo.objects.filter(stock__lt=5).count()

    return render(request, 'restaurante/inicio.html', {
        'platillos': platillos,
        'nombre_actual': request.session.get('empleado_nombre'),
        'ingreso_total': ingreso_calculado,
        'total_ordenes_exitosas': total_ordenes,
        'stock_critico': stock_critico,
        'filtro_actual': filtro,
        'titulo_filtro': titulo_filtro,
    })


def panel_turnos(request):
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')

    filtro = request.GET.get('filtro', 'hoy')
    hoy = timezone.localtime(timezone.now())
    turnos_qs = Turno.objects.all().order_by('-hora_entrada')

    # filtramos los turnos igual que las ventas
    if filtro == 'hoy':
        turnos_qs = turnos_qs.filter(hora_entrada__date=hoy.date());
        titulo_filtro = "asistencias de hoy"
    elif filtro == 'semana':
        turnos_qs = turnos_qs.filter(hora_entrada__gte=hoy - timedelta(days=7));
        titulo_filtro = "ultimos 7 dias"
    elif filtro == 'mes':
        turnos_qs = turnos_qs.filter(hora_entrada__gte=hoy - timedelta(days=30));
        titulo_filtro = "ultimos 30 dias"
    elif filtro == 'anio':
        turnos_qs = turnos_qs.filter(hora_entrada__gte=hoy - timedelta(days=365));
        titulo_filtro = "ultimo año"
    else:
        titulo_filtro = "historial completo"

    lista_turnos = list(turnos_qs)

    # le damos formato al tiempo para que no salgan puros segundos feos
    for turno in lista_turnos:
        if turno.hora_salida:
            diferencia = turno.hora_salida - turno.hora_entrada
            segundos_totales = int(diferencia.total_seconds())
            horas = segundos_totales // 3600
            minutos = (segundos_totales % 3600) // 60
            segundos = segundos_totales % 60
            turno.tiempo_trabajado = f"{horas}h {minutos}m" if horas > 0 else f"{minutos}m {segundos}s"
        else:
            turno.tiempo_trabajado = "---"

    return render(request, 'restaurante/turnos.html', {
        'turnos': lista_turnos, 'nombre_actual': request.session.get('empleado_nombre'),
        'filtro_actual': filtro, 'titulo_filtro': titulo_filtro,
    })


def admin_comandas(request):
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')
    mesas = Mesa.objects.all().order_by('numero')
    total_en_piso = 0
    mesas_ocupadas_cnt = 0

    # escaneamos a ver quien esta comiendo ahorita
    for mesa in mesas:
        comanda = mesa.comanda_set.exclude(estado='PAGADA').first()
        if comanda:
            mesa.comanda_activa = comanda
            detalles = comanda.detallecomanda_set.all()
            mesa.detalles_activa = detalles
            mesa.total_activa = sum(d.cantidad * d.platillo.precio for d in detalles)
            total_en_piso += mesa.total_activa
            mesas_ocupadas_cnt += 1
        else:
            mesa.comanda_activa = None
            mesa.total_activa = 0

    return render(request, 'restaurante/admin_comandas.html', {
        'mesas': mesas, 'nombre_actual': request.session.get('empleado_nombre'),
        'total_mesas': mesas.count(), 'mesas_ocupadas': mesas_ocupadas_cnt,
        'mesas_libres': mesas.count() - mesas_ocupadas_cnt, 'total_en_piso': total_en_piso,
    })


def panel_auditoria(request):
    # para espiar si los cajeros andan robando o les falto feria
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')

    # traemos todo el historial de cortes de caja, del mas nuevo al mas viejo
    cortes = CorteCaja.objects.all().order_by('-fecha_corte')

    return render(request, 'restaurante/auditoria.html', {
        'cortes': cortes,
        'nombre_actual': request.session.get('empleado_nombre')
    })


# modulo 3: vista de los meseros

def panel_mesas(request):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    mesas = Mesa.objects.all().order_by('numero')

    # vemos si la cocina ya saco algun plato para avisarle al mesero
    comandas_listas = Comanda.objects.filter(estado='LISTA').values_list('mesa_id', flat=True)

    return render(request, 'restaurante/mesas.html', {'mesas': mesas, 'comandas_listas': list(comandas_listas),
                                                      'nombre_actual': request.session.get('empleado_nombre')})


def ocupar_mesa(request, mesa_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    mesa = get_object_or_404(Mesa, id=mesa_id)

    #Solo puedes ocupar la mesa si REALMENTE está libre.
    if mesa.estado == 'LIBRE':
        mesa.estado = 'OCUPADA'
        mesa.save()

    return redirect('mesas')


def tomar_orden(request, mesa_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    mesa = get_object_or_404(Mesa, id=mesa_id)
    empleado = get_object_or_404(Empleado, id=request.session.get('empleado_id'))

    # buscamos si esta mesa ya tiene cuenta o le abrimos una nueva
    comanda_activa = Comanda.objects.filter(mesa=mesa).exclude(estado='PAGADA').first()

    if not comanda_activa:
        comanda_activa = Comanda.objects.create(mesa=mesa, mesero=empleado, estado='NUEVA')
        mesa.estado = 'OCUPADA';
        mesa.save()

    categorias = Categoria.objects.all()
    platillos = Platillo.objects.filter(disponible=True, stock__gt=0)
    detalles = DetalleComanda.objects.filter(comanda=comanda_activa)
    total_cuenta = sum(item.cantidad * item.platillo.precio for item in detalles)

    return render(request, 'restaurante/pos.html', {
        'mesa': mesa, 'comanda': comanda_activa, 'categorias': categorias,
        'platillos': platillos, 'detalles': detalles, 'total_cuenta': total_cuenta,
        'nombre_actual': request.session.get('empleado_nombre')
    })


def agregar_platillo(request, mesa_id, platillo_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    comanda = Comanda.objects.filter(mesa__id=mesa_id).exclude(estado='PAGADA').first()
    platillo = get_object_or_404(Platillo, id=platillo_id)

    # checamos el inventario antes de vender a lo tonto
    if comanda and platillo.stock > 0:
        detalle, creado = DetalleComanda.objects.get_or_create(comanda=comanda, platillo=platillo,
                                                               defaults={'cantidad': 1})
        if not creado: detalle.cantidad += 1; detalle.save()
        platillo.stock -= 1;
        platillo.save()
    return redirect('tomar_orden', mesa_id=mesa_id)


def eliminar_platillo(request, mesa_id, platillo_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    comanda = Comanda.objects.filter(mesa__id=mesa_id).exclude(estado='PAGADA').first()
    platillo = get_object_or_404(Platillo, id=platillo_id)

    if comanda:
        detalle = DetalleComanda.objects.filter(comanda=comanda, platillo=platillo).first()
        if detalle:
            if detalle.cantidad > 1:
                detalle.cantidad -= 1;
                detalle.save()
            else:
                detalle.delete()  # si nomas habia uno lo borramos de la cuenta
            platillo.stock += 1;
            platillo.save()
    return redirect('tomar_orden', mesa_id=mesa_id)


def agregar_comentario(request, mesa_id, detalle_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    if request.method == 'POST':
        detalle = get_object_or_404(DetalleComanda, id=detalle_id)
        detalle.comentarios = request.POST.get('comentario', '').strip()  # p. ej: "sin cebolla compa"
        detalle.save()
    return redirect('tomar_orden', mesa_id=mesa_id)


def enviar_cocina(request, mesa_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    comanda = Comanda.objects.filter(mesa__id=mesa_id).exclude(estado='PAGADA').first()

    if comanda and comanda.estado == 'NUEVA':
        if DetalleComanda.objects.filter(comanda=comanda).exists():
            comanda.estado = 'PENDIENTE';
            comanda.save()

            # magazo con websockets para que a la cocina le suene la campana
            channel_layer = get_channel_layer()
            async_to_sync(channel_layer.group_send)("cocina", {"type": "update_tickets"})

    return redirect('mesas')


def pedir_cuenta(request, mesa_id):
    if request.session.get('empleado_rol') != 'MESERO': return redirect('login')
    comanda = Comanda.objects.filter(mesa__id=mesa_id).exclude(estado='PAGADA').first()

    if comanda:
        #La cocina debe haber marcado la orden como LISTA
        if comanda.estado != 'LISTA':
            from django.contrib import messages
            messages.error(request,
                           f" Error: La Mesa {comanda.mesa.numero} aún tiene platillos en preparación. La cocina debe marcar la orden como 'LISTA' primero.")
            return redirect('tomar_orden', mesa_id=mesa_id)

        # Si ya está lista, procedemos a cobrar
        comanda.estado = 'POR_COBRAR'
        comanda.save()

        # Notificamos a la caja en tiempo real vía WebSocket
        try:
            channel_layer = get_channel_layer()
            async_to_sync(channel_layer.group_send)("caja", {"type": "update_caja"})
        except Exception:
            pass

    return redirect('mesas')


# modulo 4: la cocina (kds)

def panel_cocina(request):
    if request.session.get('empleado_rol') != 'COCINERO': return redirect('login')
    # puros tickets vivos
    comandas = Comanda.objects.filter(estado__in=['EN_COCINA', 'PENDIENTE', 'PREPARANDO']).order_by('fecha_creacion')
    return render(request, 'restaurante/cocina.html',
                  {'comandas': comandas, 'nombre_actual': request.session.get('empleado_nombre')})


def cambiar_estado_cocina(request, comanda_id):
    if request.session.get('empleado_rol') != 'COCINERO': return redirect('login')
    comanda = get_object_or_404(Comanda, id=comanda_id)

    # brincamos de estado pa que cambie el color en la pantalla
    if comanda.estado in ['EN_COCINA', 'PENDIENTE']:
        comanda.estado = 'PREPARANDO'
    elif comanda.estado == 'PREPARANDO':
        comanda.estado = 'LISTA'
    comanda.save()
    return redirect('cocina')


def orden_lista(request, comanda_id):
    if request.session.get('empleado_rol') != 'COCINERO': return redirect('login')
    comanda = get_object_or_404(Comanda, id=comanda_id)
    comanda.estado = 'LISTA'
    comanda.save()

    # notificamos a los meseros y cajeros
    try:
        channel_layer = get_channel_layer()
        async_to_sync(channel_layer.group_send)("cocina", {"type": "update_tickets"})
        async_to_sync(channel_layer.group_send)("caja", {"type": "update_caja"})
    except Exception:
        pass

    return redirect('cocina')


def cocina_stock(request):
    # pa que el cocinero apague cosas del menu si se acabo el ingrediente
    if request.session.get('empleado_rol') != 'COCINERO': return redirect('login')

    # Atrapamos lo que el cocinero haya escrito en la barra, sino hay nada queda vacio
    busqueda = request.GET.get('q', '').strip()

    if busqueda:
        # Objetos Q buscando en Platillo "O" (|) en Categoría
        platillos = Platillo.objects.filter(
            Q(nombre__icontains=busqueda) | Q(categoria__nombre__icontains=busqueda)
        ).order_by('categoria__nombre', 'nombre')
    else:
        platillos = Platillo.objects.all().order_by('categoria__nombre', 'nombre')

    return render(request, 'restaurante/cocina_stock.html', {
        'platillos': platillos,
        'nombre_actual': request.session.get('empleado_nombre'),
        'busqueda': busqueda  # Lo pasamos al html para que la barra no se borre al buscar
    })

def agotar_platillo(request, platillo_id):
    if request.session.get('empleado_rol') != 'COCINERO': return redirect('login')
    platillo = get_object_or_404(Platillo, id=platillo_id)
    platillo.disponible = not platillo.disponible  # switcheamos entre activo e inactivo
    if not platillo.disponible: platillo.stock = 0
    platillo.save()
    return redirect('cocina_stock')


# modulo 5: los dineros (caja)

def panel_caja(request):
    if request.session.get('empleado_rol') != 'CAJERO': return redirect('login')

    # el cajero solo ve las mesas que ya comieron y pidieron cuenta
    comandas = Comanda.objects.filter(estado__in=['LISTA', 'POR_COBRAR']).order_by('fecha_creacion')
    for comanda in comandas:
        comanda.total_calculado = sum(d.cantidad * d.platillo.precio for d in comanda.detallecomanda_set.all())
    return render(request, 'restaurante/caja.html',
                  {'comandas': comandas, 'nombre_actual': request.session.get('empleado_nombre')})


def cobrar_cuenta(request, comanda_id):
    if request.session.get('empleado_rol') != 'CAJERO': return redirect('login')
    comanda = get_object_or_404(Comanda, id=comanda_id)

    if request.method == 'POST':
        def limpiar_monto(valor_raw):
            if not valor_raw: return 0.0
            val_str = str(valor_raw).strip().lower()
            try:
                num = abs(float(val_str))
                # 🔥 EL BLINDAJE EXACTO QUE PEDISTE: Si se pasa, lo topamos a 99,999.0
                return min(num, 99999.0)
            except (ValueError, OverflowError):
                # Si mete basura irreconocible ("hola"), mandamos un código de error (-1.0)
                return -1.0

        propina = limpiar_monto(request.POST.get('propina'))
        monto_recibido = limpiar_monto(request.POST.get('monto_recibido'))
        cambio = limpiar_monto(request.POST.get('cambio'))

        # 🔥 PREVENCIÓN DE FALLA SILENCIOSA: Si algo falló, rebotamos el cobro
        if propina == -1.0 or monto_recibido == -1.0 or cambio == -1.0:
            from django.contrib import messages
            messages.error(request,
                           f"Error de cobro en Mesa {comanda.mesa.numero}: Cantidad inválida. Intenta nuevamente.")
            return redirect('caja')

        comanda.propina = propina
        comanda.metodo_pago = request.POST.get('metodo_pago', 'EFECTIVO')
        comanda.estado = 'PAGADA'
        comanda.save()

        comanda.mesa.estado = 'LIBRE'
        comanda.mesa.save()

        # Avisamos a la cocina para que borre el ticket si es que sigue ahí
        try:
            from channels.layers import get_channel_layer
            from asgiref.sync import async_to_sync
            channel_layer = get_channel_layer()
            async_to_sync(channel_layer.group_send)("cocina", {"type": "update_tickets"})
        except Exception:
            pass

        return redirect(f'/caja/ticket/{comanda.id}/?recibido={monto_recibido}&cambio={cambio}')
    return redirect('caja')


def imprimir_ticket(request, comanda_id):
    if request.session.get('empleado_rol') not in ['CAJERO', 'ADMIN']: return redirect('login')
    comanda = get_object_or_404(Comanda, id=comanda_id)
    detalles = DetalleComanda.objects.filter(comanda=comanda)

    subtotal = float(sum(d.cantidad * d.platillo.precio for d in detalles))
    propina = float(getattr(comanda, 'propina', 0.0))
    total = subtotal + propina

    monto_recibido_str = request.GET.get('recibido', '0')
    cambio_str = request.GET.get('cambio', '0')
    monto_recibido = float(monto_recibido_str) if monto_recibido_str else 0.0
    cambio = float(cambio_str) if cambio_str else 0.0

    return render(request, 'restaurante/ticket.html', {
        'comanda': comanda, 'detalles': detalles, 'subtotal': round(subtotal, 2),
        'propina': round(propina, 2), 'total': round(total, 2),
        'metodo_pago': getattr(comanda, 'metodo_pago', 'EFECTIVO'),
        'monto_recibido': round(monto_recibido, 2), 'cambio': round(cambio, 2),
        'fecha_impresion': timezone.localtime(timezone.now())
    })


def corte_caja(request):
    if request.session.get('empleado_rol') != 'CAJERO': return redirect('login')

    # buscamos todo lo que el wey haya cobrado en el dia y no se haya cortado
    comandas_pendientes = Comanda.objects.filter(estado='PAGADA', corte_realizado=False)
    total_efectivo = 0.0
    total_tarjeta = 0.0

    for c in comandas_pendientes:
        subtotal = sum(d.cantidad * d.platillo.precio for d in c.detallecomanda_set.all())
        total_comanda = float(subtotal) + float(c.propina)
        if c.metodo_pago == 'EFECTIVO':
            total_efectivo += total_comanda
        else:
            total_tarjeta += total_comanda

    return render(request, 'restaurante/corte_caja.html', {
        'total_efectivo': total_efectivo, 'total_tarjeta': total_tarjeta,
        'total_ventas': total_efectivo + total_tarjeta, 'cantidad_ordenes': comandas_pendientes.count(),
        'nombre_actual': request.session.get('empleado_nombre')
    })


def procesar_corte(request):
    if request.session.get('empleado_rol') != 'CAJERO': return redirect('login')

    if request.method == 'POST':
        # evitamos que haga cortes vacíos
        comandas_pendientes = Comanda.objects.filter(estado='PAGADA', corte_realizado=False)
        if not comandas_pendientes.exists():
            return redirect('logout')  # Si no hay nada que cortar, lo pateamos directo a la salida

        efectivo_declarado = float(request.POST.get('efectivo_declarado', 0.0))
        total_efectivo = float(request.POST.get('total_efectivo', 0.0))
        total_tarjeta = float(request.POST.get('total_tarjeta', 0.0))

        diferencia = efectivo_declarado - total_efectivo

        cajero = Empleado.objects.get(id=request.session.get('empleado_id'))
        CorteCaja.objects.create(cajero=cajero, total_efectivo_sistema=total_efectivo,
                                 total_tarjeta_sistema=total_tarjeta, efectivo_declarado=efectivo_declarado,
                                 diferencia=diferencia)

        comandas_pendientes.update(corte_realizado=True)
        return redirect('logout')

    return redirect('caja')

# modulo 6: el directorio del personal

def panel_personal(request):
    # el admin ya solo tiene permiso pa verlos, no para crearlos
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')
    empleados = Empleado.objects.all().order_by('-activo', 'rol', 'nombre')
    return render(request, 'restaurante/personal.html', {
        'empleados': empleados,
        'nombre_actual': request.session.get('empleado_nombre')
    })


# modulo 7: las graficas (reportes pal jefe)

def panel_reportes(request):
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')
    comandas = Comanda.objects.filter(estado='PAGADA').order_by('fecha_creacion')
    ventas_por_dia = {}
    total_ingresos = 0.0
    total_ordenes = comandas.count()

    # armamos el json que se va a tragar chart.js en la vista
    for comanda in comandas:
        fecha_str = timezone.localtime(comanda.fecha_creacion).strftime('%d/%m/%Y')
        subtotal = float(sum(d.cantidad * d.platillo.precio for d in comanda.detallecomanda_set.all()))
        propina = float(getattr(comanda, 'propina', 0.0))
        total_comanda = subtotal + propina
        ventas_por_dia[fecha_str] = ventas_por_dia.get(fecha_str, 0.0) + total_comanda
        total_ingresos += total_comanda

    return render(request, 'restaurante/reportes.html', {
        'nombre_actual': request.session.get('empleado_nombre'),
        'fechas_grafica': list(ventas_por_dia.keys()),
        'totales_grafica': list(ventas_por_dia.values()),
        'total_ingresos': round(total_ingresos, 2),
        'total_ordenes': total_ordenes,
    })


def exportar_excel(request):
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')
    response = HttpResponse(content_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet')
    response['Content-Disposition'] = 'attachment; filename="reporte_ventas_zynchro.xlsx"'
    wb = openpyxl.Workbook()
    ws = wb.active;
    ws.title = "ventas historicas"
    ws.append(['ID Comanda', 'Fecha y Hora', 'Mesero', 'Mesa', 'Total Pagado ($)'])

    for c in Comanda.objects.filter(estado='PAGADA').order_by('-fecha_creacion'):
        total = sum(d.cantidad * d.platillo.precio for d in c.detallecomanda_set.all())
        ws.append([c.id, timezone.localtime(c.fecha_creacion).strftime('%d/%m/%Y %H:%M'), c.mesero.nombre,
                   f"Mesa {c.mesa.numero}", total])
    wb.save(response)
    return response


def exportar_pdf(request):
    if request.session.get('empleado_rol') != 'ADMIN': return redirect('login')
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = 'attachment; filename="reporte_ventas_zynchro.pdf"'
    p = canvas.Canvas(response, pagesize=letter)
    p.setFont("Helvetica-Bold", 16);
    p.drawString(200, 750, "REPORTE DE VENTAS - ZYNCHRO")
    p.setFont("Helvetica", 12);
    y = 700
    p.drawString(50, y, "ID");
    p.drawString(100, y, "Fecha");
    p.drawString(250, y, "Mesero");
    p.drawString(350, y, "Mesa");
    p.drawString(450, y, "Total")
    p.line(50, y - 5, 500, y - 5);
    y -= 25

    total_global = 0
    for c in Comanda.objects.filter(estado='PAGADA').order_by('-fecha_creacion'):
        if y < 50: p.showPage(); p.setFont("Helvetica", 12); y = 750  # saltamos de pagina si ya no cabe
        total = sum(d.cantidad * d.platillo.precio for d in c.detallecomanda_set.all())
        total_global += total
        p.drawString(50, y, str(c.id));
        p.drawString(100, y, timezone.localtime(c.fecha_creacion).strftime('%d/%m/%Y'))
        p.drawString(250, y, str(c.mesero.nombre));
        p.drawString(350, y, str(c.mesa.numero));
        p.drawString(450, y, f"${total}");
        y -= 20

    p.line(50, y, 500, y);
    p.setFont("Helvetica-Bold", 12)
    p.drawString(350, y - 20, "INGRESO TOTAL:");
    p.drawString(450, y - 20, f"${total_global}")
    p.showPage();
    p.save()
    return response


# modulo 8: el sotano (solo pa soporte tecnico y db admins)

def panel_tecnico(request):
    if request.session.get('empleado_rol') != 'TECNICO': return redirect('login')

    empleados = Empleado.objects.all().order_by('-activo', 'rol')

    # escaner de salud: le preguntamos a dbngin cuanto pesa nuestra base de datos de mysql
    db_name = settings.DATABASES['default']['NAME']
    db_size_bytes = 0

    try:
        # inyectamos un query puro para leer el schema
        with connection.cursor() as cursor:
            cursor.execute("""
                           SELECT COALESCE(SUM(data_length + index_length), 0)
                           FROM information_schema.tables
                           WHERE table_schema = %s;
                           """, [db_name])
            row = cursor.fetchone()
            if row and row[0]:
                db_size_bytes = int(row[0])
    except Exception as e:
        print(f"chale, trono al leer el peso de mysql: {e}")
        db_size_bytes = 0

    # acomodamos los bytes pa que el dashboard no tire puro numero raro
    if db_size_bytes < (1024 * 1024):
        db_size_formateado = f"{round(db_size_bytes / 1024, 2)} KB"
    else:
        db_size_formateado = f"{round(db_size_bytes / (1024 * 1024), 2)} MB"

    # armamos el paquete de variables pal template
    sys_info = {
        'python_version': platform.python_version(),
        'django_version': django.get_version(),
        'os_name': platform.system() + ' ' + platform.release(),
        'db_size': db_size_formateado,
        'db_engine': 'MySQL (DBngin)'  # hardcodeado porque ya sabemos que usamos dbngin
    }

    return render(request, 'restaurante/tecnico.html', {
        'empleados': empleados,
        'nombre_actual': request.session.get('empleado_nombre'),
        'sys_info': sys_info,
    })


# poder absoluto del tecnico: altas
def agregar_empleado(request):
    if request.session.get('empleado_rol') != 'TECNICO': return redirect('login')

    if request.method == 'POST':
        nombre_nuevo = request.POST.get('nombre').strip()
        rol_nuevo = request.POST.get('rol')
        pin_nuevo = request.POST.get('pin').strip()

        # 🔥 REGLA SUPREMA: Solo puede existir UN TÉCNICO activo en todo el restaurante
        if rol_nuevo == 'TECNICO' and Empleado.objects.filter(rol='TECNICO', activo=True).exists():
            messages.error(request,
                           "Error de Seguridad: El sistema solo admite un perfil TÉCNICO para evitar conflictos de auditoría.")

        # REGLA 1: Evitar que el PIN se repita en cualquier parte del sistema
        elif Empleado.objects.filter(pin_acceso=pin_nuevo).exists():
            messages.error(request, f"Error: El PIN '{pin_nuevo}' ya está en uso por otro empleado.")

        # REGLA 2: Evitar nombres duplicados dentro del MISMO rol (iexact ignora mayúsculas/minúsculas)
        elif Empleado.objects.filter(nombre__iexact=nombre_nuevo, rol=rol_nuevo).exists():
            messages.error(request, f"Error: Ya existe alguien llamado '{nombre_nuevo}' con el rol de {rol_nuevo}.")

        # Si pasa todos los filtros de seguridad, lo creamos
        else:
            Empleado.objects.create(nombre=nombre_nuevo, rol=rol_nuevo, pin_acceso=pin_nuevo)
            messages.success(request, f"¡Éxito! El empleado {nombre_nuevo} fue registrado correctamente.")

    return redirect('panel_tecnico')


# poder absoluto del tecnico: bajas logicas
def eliminar_empleado(request, empleado_id):
    if request.session.get('empleado_rol') != 'TECNICO': return redirect('login')
    empleado = get_object_or_404(Empleado, id=empleado_id)

    # pa que el tecnico no se pueda dar de baja a si mismo por accidente
    if empleado.id != request.session.get('empleado_id'):

        # baja logica pa no perder el historial de comandas
        empleado.activo = False
        empleado.save()

        # si lo corremos a medio turno, le hacemos clock-out a la mala
        turno_abierto = Turno.objects.filter(empleado=empleado, hora_salida__isnull=True).first()
        if turno_abierto:
            turno_abierto.hora_salida = timezone.now()
            turno_abierto.save()

    return redirect('panel_tecnico')


# poder absoluto del tecnico: reseteo de claves
def restablecer_pin(request, empleado_id):
    if request.session.get('empleado_rol') != 'TECNICO': return redirect('login')

    if request.method == 'POST':
        empleado = get_object_or_404(Empleado, id=empleado_id)
        # Limpiamos los espacios en blanco
        nuevo_pin = request.POST.get('nuevo_pin', '').strip()

        #  Evitar PINs vacíos
        if not nuevo_pin:
            messages.error(request, "Error: El PIN no puede estar en blanco.")
        elif Empleado.objects.filter(pin_acceso=nuevo_pin).exclude(id=empleado_id).exists():
            messages.error(request, f"Error: El PIN '{nuevo_pin}' ya está siendo usado por otro empleado.")
        else:
            empleado.pin_acceso = nuevo_pin
            empleado.save()
            messages.success(request, f"¡Éxito! Clave de {empleado.nombre} reseteada.")

    return redirect('panel_tecnico')


def generar_respaldo(request):
    if request.session.get('empleado_rol') != 'TECNICO': return redirect('login')
    db_path = os.path.join(settings.BASE_DIR, 'db.sqlite3')

    # ojo: este era pal sqlite, para respaldar mysql hay que hacer un dump
    # pero lo dejamos asi por si algun dia se regresan a sqlite
    if os.path.exists(db_path):
        return FileResponse(open(db_path, 'rb'), as_attachment=True, filename='respaldo_zynchro.sqlite3')
    return redirect('panel_tecnico')