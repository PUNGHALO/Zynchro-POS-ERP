from django.contrib import admin
from .models import Empleado, Turno, Comanda, Platillo, Mesa, Categoria

# Registramos los modelos para verlos en el Django Admin
admin.site.register(Empleado)
admin.site.register(Turno)
admin.site.register(Comanda)
admin.site.register(Platillo)
admin.site.register(Mesa)
admin.site.register(Categoria)