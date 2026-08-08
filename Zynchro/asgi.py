import os
from django.core.asgi import get_asgi_application
from channels.routing import ProtocolTypeRouter, URLRouter
from channels.auth import AuthMiddlewareStack
from django.urls import path

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'Zynchro.settings')

django_asgi_app = get_asgi_application()

# Ahora sí importamos nuestro consumidor
from restaurante.consumers import CocinaConsumer

application = ProtocolTypeRouter({
    "http": django_asgi_app,

    # Activamos la ruta del Tiempo Real
    "websocket": AuthMiddlewareStack(
        URLRouter([
            path("ws/cocina/", CocinaConsumer.as_asgi()),
        ])
    ),
})