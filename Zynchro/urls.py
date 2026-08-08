from django.urls import path
from restaurante import views
from django.contrib import admin

urlpatterns = [
    path('admin/', admin.site.urls),
    # --- AUTENTICACIÓN ---
    path('', views.login_empleado, name='login'),
    path('logout/', views.logout_empleado, name='logout'),

    # --- PANEL ADMINISTRATIVO PRINCIPAL ---
    path('admin-panel/', views.pantalla_inicio, name='inicio'),
    path('admin-panel/turnos/', views.panel_turnos, name='turnos'),
    path('admin-panel/personal/', views.panel_personal, name='personal'),
    path('admin-panel/comandas/', views.admin_comandas, name='admin_comandas'),
    path('admin-panel/auditoria/', views.panel_auditoria, name='auditoria'),  # <--- NUEVA RUTA

    # --- REPORTES GERENCIALES ---
    path('admin-panel/reportes/', views.panel_reportes, name='reportes'),
    path('admin-panel/reportes/pdf/', views.exportar_pdf, name='exportar_pdf'),
    path('admin-panel/reportes/excel/', views.exportar_excel, name='exportar_excel'),

    # --- ACCIONES INTERNAS RRHH ---
    path('admin-panel/personal/agregar/', views.agregar_empleado, name='agregar_empleado'),
    path('admin-panel/personal/eliminar/<int:empleado_id>/', views.eliminar_empleado, name='eliminar_empleado'),

    # --- MÓDULO OPERATIVO: MESEROS ---
    path('mesas/', views.panel_mesas, name='mesas'),
    path('mesa/<int:mesa_id>/ocupar/', views.ocupar_mesa, name='ocupar_mesa'),
    path('mesa/<int:mesa_id>/orden/', views.tomar_orden, name='tomar_orden'),
    path('mesa/<int:mesa_id>/agregar/<int:platillo_id>/', views.agregar_platillo, name='agregar_platillo'),
    path('mesa/<int:mesa_id>/eliminar/<int:platillo_id>/', views.eliminar_platillo, name='eliminar_platillo'),
    # 👇 NUEVA RUTA PARA COMENTARIOS 👇
    path('mesa/<int:mesa_id>/comentario/<int:detalle_id>/', views.agregar_comentario, name='agregar_comentario'),
    path('mesa/<int:mesa_id>/enviar/', views.enviar_cocina, name='enviar_cocina'),
    path('mesa/<int:mesa_id>/cuenta/', views.pedir_cuenta, name='pedir_cuenta'),

    # --- MÓDULO OPERATIVO: COCINA ---
    path('cocina/', views.panel_cocina, name='cocina'),
    path('cocina/orden/<int:comanda_id>/cambiar-estado/', views.cambiar_estado_cocina, name='cambiar_estado_cocina'),
    path('cocina/orden/<int:comanda_id>/lista/', views.orden_lista, name='orden_lista'),
    path('cocina/stock/', views.cocina_stock, name='cocina_stock'),
    path('cocina/stock/agotar/<int:platillo_id>/', views.agotar_platillo, name='agotar_platillo'),

    # --- MÓDULO OPERATIVO: CAJA ---
    path('caja/', views.panel_caja, name='caja'),
    path('caja/cobrar/<int:comanda_id>/', views.cobrar_cuenta, name='cobrar_cuenta'),
    path('caja/ticket/<int:comanda_id>/', views.imprimir_ticket, name='imprimir_ticket'),
    # 👇 RUTAS NUEVAS PARA EL CORTE Z 👇
    path('caja/corte/', views.corte_caja, name='corte_caja'),
    path('caja/corte/procesar/', views.procesar_corte, name='procesar_corte'),

    # --- MÓDULO DE SOPORTE TÉCNICO ---
    path('soporte/', views.panel_tecnico, name='panel_tecnico'),
    path('soporte/pin/<int:empleado_id>/', views.restablecer_pin, name='restablecer_pin'),
    path('soporte/respaldo/', views.generar_respaldo, name='generar_respaldo'),
]