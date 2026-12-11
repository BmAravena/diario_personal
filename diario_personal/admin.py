from django.contrib import admin
from django.contrib.auth.admin import UserAdmin

from .models import (
	Adjunto,
	Categoria,
	Comentario,
	Entrada,
	HistorialEstado,
	PerfilAcceso,
	SesionActividad,
	Usuario,
)


@admin.register(Usuario)
class UsuarioAdmin(UserAdmin):
    """Muestra los campos heredados y los campos personalizados del usuario."""

    list_display = (
        "username",
        "email",
        "first_name",
        "last_name",
        "telefono",
        "is_staff",
        "is_active",
    )
    search_fields = ("username", "email", "first_name", "last_name", "telefono")

    fieldsets = UserAdmin.fieldsets + (
        (
            "Información personal adicional",
            {"fields": ("telefono", "fecha_nacimiento", "biografia", "perfiles", "activo")},
        ),
    )
    add_fieldsets = UserAdmin.add_fieldsets

    filter_horizontal = (
        "groups",
        "user_permissions",
        "perfiles",
    )


# Register your models here.
admin.site.site_header = "Diario Personal"
admin.site.register(
	[
		Adjunto,
		Categoria,
		Comentario,
		Entrada,
		HistorialEstado,
		PerfilAcceso,
		SesionActividad,
	]
)
