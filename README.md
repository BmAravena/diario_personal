# diario_personal

Proyecto Django con autenticación, permisos por grupos y documentación de API.

## Autenticación

- Modelo de usuario personalizado: `diario_personal.Usuario` (extiende `AbstractUser`).
- `AUTH_USER_MODEL = 'diario_personal.Usuario'`.
- Rutas:
  - `/login/` iniciar sesión
  - `/logout/` cerrar sesión (POST)
  - `/registro/` registro de usuarios
  - `/accounts/password_reset/` recuperación de contraseña
- Usuario administrador creado:
  - **username:** `benjamin`
  - **password:** `12345678`

## Grupos creados

- `Administradores`: todos los permisos.
- `Editores`: crear, editar y consultar entradas, categorías, comentarios y adjuntos.
- `Lectores`: solo consultar.

## Documentación de API

- Swagger: http://127.0.0.1:8000/swagger/
- ReDoc: http://127.0.0.1:8000/redoc/

La API usa `SessionAuthentication` y requiere un usuario autenticado.

## Instalación

```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```
