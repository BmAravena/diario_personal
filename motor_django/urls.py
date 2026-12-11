"""
URL configuration for motor_django project.
"""
from django.contrib import admin
from django.urls import include, path
from django.contrib.auth import views as auth_views
from drf_yasg import openapi
from drf_yasg.views import get_schema_view

from diario_personal import views

handler404 = 'diario_personal.views.not_found'
handler403 = 'diario_personal.views.forbidden'

schema_view = get_schema_view(
    openapi.Info(
        title="Documentación API Diario Personal",
        default_version='v1.0.0',
        description="Descripción general de los endpoints disponibles en Diario Personal",
        contact=openapi.Contact(
            name="Benjamín Aravena",
            email="benjamin.aravena@example.com",
        ),
    ),
    public=True,
)

urlpatterns = [
    path('', views.home, name='home'),
    path('admin/', admin.site.urls),
    path('diario_personal/', include('diario_personal.urls')),

    # URL's de autenticación incluidas con Django
    path('accounts/', include('django.contrib.auth.urls')),
    path('login/', auth_views.LoginView.as_view(), name='login'),
    path('logout/', views.logout_view, name='logout'),
    path('registro/', views.registro, name='registro'),

    # Documentación de la API
    path("swagger/", schema_view.with_ui("swagger", cache_timeout=0), name="swagger"),
    path("redoc/", schema_view.with_ui("redoc", cache_timeout=0), name="redoc"),
]
