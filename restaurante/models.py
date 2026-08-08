from django.db import models
from django.utils import timezone  # NUEVO: Necesario para registrar la hora exacta de los turnos

# 1. CATEGORÍAS de comida :p
# Tabla para agrupar los platillos y no este en desorden
class Categoria(models.Model):
    # charfield para texto corto y unique=true es para que no haya dps categorias llamadas igual
    nombre = models.CharField(max_length=50, unique=True)

    # __str__ estafuncion de python para que al imrpimir esta categoria el sistema muestre el nombre real
    def __str__(self):
        return self.nombre


# 2. EMPLEADOS
class Empleado(models.Model):
    # lista de opciones predefinidas. El primer valor ('MESERO') es lo que se guarda en la base de datos.
    # El segundo valor ('Mesero') es lo que leerá el usuario en la pantalla.
    ROLES = [
        ('MESERO', 'Mesero'),
        ('COCINERO', 'Cocinero'),
        ('CAJERO', 'Cajero'),
        ('ADMIN', 'Administrador (Gerente)'),
        ('TECNICO', 'Técnico de Soporte')  # 👇 NUEVO ROL
    ]
    # choices=ROLES obliga a que el empleado solo pueda tener uno de los 4 roles
    nombre = models.CharField(max_length=100)
    rol = models.CharField(max_length=20, choices=ROLES)
    # Usamos CharField para el PIN en vez de IntegerField porque un PIN puede empezar con cero
    # unique=True asegura que dos meseros no tengan el mismo PIN.
    pin_acceso = models.CharField(max_length=4, unique=True)
    activo = models.BooleanField(default=True)
    def __str__(self):
        return f"{self.nombre} - {self.rol}"


# 3.MESAS
class Mesa(models.Model):
    ESTADOS = [
        ('LIBRE', 'Libre'),
        ('OCUPADA', 'Ocupada'),
    ]
    # IntegerField es para números enteros. unique=True para que no haya dos mesas llamadas igual
    numero = models.IntegerField(unique=True)
    # Capacidad de la mesa
    capacidad = models.IntegerField()
    # default='LIBRE' hace que cuando des de alta una mesa nueva, apareazca automáticamente como Libre.
    estado = models.CharField(max_length=20, choices=ESTADOS, default='LIBRE')

    def __str__(self):
        return f"Mesa {self.numero}"


# 4.PLATILLOS
class Platillo(models.Model):
    # ForeignKey es la línea que conecta dos tablas (------)
    # on_delete=models.SET_NULL: Si borras la categoría "Postres", los pasteles no se borran del sistema, su categoría queda en blanco.
    categoria = models.ForeignKey(Categoria, on_delete=models.SET_NULL, null=True)
    nombre = models.CharField(max_length=100)
    # TextField es para textos largos sin límite estricto. y blank=True significa que este campo no es obligatorio llenarlo.
    descripcion = models.TextField(blank=True)
    # DecimalField es para dinero. usamos max_digits=8 y decimal_places=2 para guardar un limite de precio.
    precio = models.DecimalField(max_digits=8, decimal_places=2)

    # NUEVO: Campo agregado para gestionar el inventario real en base de datos
    stock = models.IntegerField(default=0)
    disponible = models.BooleanField(default=True)

    def __str__(self):
        return self.nombre


# 5.COMANDAS
class Comanda(models.Model):
    ESTADOS = [
        ('NUEVA', 'Tomada por Mesero'),
        ('EN_COCINA', 'En KDS Cocina'),
        ('LISTA', 'Lista para entregar'),
        ('POR_COBRAR', 'Por Cobrar'), # NUEVO: Agregado para la lógica de la Caja
        ('PAGADA', 'Pagada en Caja'),
    ]
    # on_delete=models.CASCADE: CASCADE significa efecto dominó.
    # Si en el sistema borras la Mesa 5, se borrarán TODAS las comandas que tenía esa mesa.
    mesa = models.ForeignKey(Mesa, on_delete=models.CASCADE)
    # Conecta al mesero. Si se borra al mesero, la comanda no se borra,
    # solo el campo de mesero queda en blanco (SET_NULL) para no perder tu historial de ventas.
    mesero = models.ForeignKey(Empleado, on_delete=models.SET_NULL, null=True)
    estado = models.CharField(max_length=20, choices=ESTADOS, default='NUEVA')
    propina = models.FloatField(default=0.0)
    metodo_pago = models.CharField(max_length=20, default='EFECTIVO')
    # auto_now_add=True: Django captura automáticamente la fecha y hora de la mac y la gurda
    fecha_creacion = models.DateTimeField(auto_now_add=True)
    corte_realizado = models.BooleanField(default=False)

    def __str__(self):
        return f"Comanda #{self.id} - Mesa {self.mesa.numero}"


# 6.DETALLE DE COMANDA
class DetalleComanda(models.Model):
    comanda = models.ForeignKey(Comanda, on_delete=models.CASCADE)
    platillo = models.ForeignKey(Platillo, on_delete=models.CASCADE)
    cantidad = models.IntegerField(default=1)
    comentarios = models.CharField(max_length=255, blank=True, null=True)

    def __str__(self):
        return f"{self.cantidad} x {self.platillo.nombre}"


# 7. CONTROL DE TURNOS (NUEVO MÓDULO)
class Turno(models.Model):
    empleado = models.ForeignKey(Empleado, on_delete=models.CASCADE)
    hora_entrada = models.DateTimeField(default=timezone.now)
    hora_salida = models.DateTimeField(null=True, blank=True)

    def __str__(self):
        return f"Turno de {self.empleado.nombre} - {self.hora_entrada.strftime('%d/%m/%Y')}"


class CorteCaja(models.Model):
    cajero = models.ForeignKey(Empleado, on_delete=models.SET_NULL, null=True)
    fecha_corte = models.DateTimeField(auto_now_add=True)
    total_efectivo_sistema = models.FloatField(default=0.0)
    total_tarjeta_sistema = models.FloatField(default=0.0)
    efectivo_declarado = models.FloatField(default=0.0)
    diferencia = models.FloatField(default=0.0) # Negativo = Faltante, Positivo = Sobrante

    def __str__(self):
        return f"Corte {self.id} - {self.fecha_corte.strftime('%d/%m/%Y %H:%M')}"
