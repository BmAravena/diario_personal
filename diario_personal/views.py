from django.contrib import messages
from django.contrib.auth import login, logout
from django.contrib.auth.decorators import login_required, permission_required
from django.contrib.auth.mixins import LoginRequiredMixin, PermissionRequiredMixin
from django.contrib.auth.models import Group
from django.shortcuts import get_object_or_404, redirect, render
from django.urls import reverse_lazy
from django.views.generic import (
	CreateView,
	DeleteView,
	DetailView,
	ListView,
	UpdateView,
)
from django.views.decorators.http import require_POST
from rest_framework import viewsets
from rest_framework.authentication import SessionAuthentication
from rest_framework.permissions import IsAuthenticated

from . import serializer as ser
from .forms import (
	CategoriaCreationForm,
	CategoriaUpdateForm,
	ComentarioCreationForm,
	ComentarioUpdateForm,
	EntradaCreationForm,
	EntradaUpdateForm,
	FormularioGrupo,
	UsuarioCreationForm,
	UsuarioUpdateForm,
)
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


# ---------------------------------------------------------------------------
# API REST
# ---------------------------------------------------------------------------

class SessionAuthModelViewSet(viewsets.ModelViewSet):
	"""Restringe el acceso a la API a usuarios autenticados por sesión."""

	authentication_classes = [SessionAuthentication]
	permission_classes = [IsAuthenticated]


class AdjuntoViewSet(SessionAuthModelViewSet):
	queryset = Adjunto.objects.all()
	serializer_class = ser.AdjuntoSerializer


class CategoriaViewSet(SessionAuthModelViewSet):
	queryset = Categoria.objects.all()
	serializer_class = ser.CategoriaSerializer


class ComentarioViewSet(SessionAuthModelViewSet):
	queryset = Comentario.objects.all()
	serializer_class = ser.ComentarioSerializer


class EntradaViewSet(SessionAuthModelViewSet):
	queryset = Entrada.objects.all()
	serializer_class = ser.EntradaSerializer


class HistorialEstadoViewSet(SessionAuthModelViewSet):
	queryset = HistorialEstado.objects.all()
	serializer_class = ser.HistorialEstadoSerializer


class PerfilAccesoViewSet(SessionAuthModelViewSet):
	queryset = PerfilAcceso.objects.all()
	serializer_class = ser.PerfilAccesoSerializer


class SesionActividadViewSet(SessionAuthModelViewSet):
	queryset = SesionActividad.objects.all()
	serializer_class = ser.SesionActividadSerializer


class UsuarioViewSet(SessionAuthModelViewSet):
	queryset = Usuario.objects.all()
	serializer_class = ser.UsuarioSerializer


# ---------------------------------------------------------------------------
# Autenticación
# ---------------------------------------------------------------------------

def registro(request):
	"""Registro de nuevos usuarios mediante FBV."""
	if request.user.is_authenticated:
		return redirect('home')

	if request.method == 'POST':
		form = UsuarioCreationForm(request.POST)
		if form.is_valid():
			user = form.save()
			login(request, user)
			messages.success(request, "Registro Exitoso. ¡Bienvenido!")
			return redirect('/')
		messages.error(
			request,
			"No ha sido posible Registrarlo. Por favor revise el formulario por errores.",
		)
	else:
		form = UsuarioCreationForm()

	return render(request, 'registration/registro.html', {'form': form})


def logout_view(request):
	"""Cierra la sesión del usuario y limpia la data de SESSION."""
	logout(request)
	messages.success(request, "Sesión cerrada correctamente.")
	return redirect('login')


# ---------------------------------------------------------------------------
# Listados
# ---------------------------------------------------------------------------

class UserListView(LoginRequiredMixin, PermissionRequiredMixin, ListView):
	permission_required = "diario_personal.view_usuario"
	model = Usuario
	queryset = Usuario.objects.filter(activo=True)
	template_name = 'diario_personal/usersViews/user_list.html'
	context_object_name = 'users'


@require_POST
@login_required
@permission_required("diario_personal.delete_usuario", raise_exception=True)
def eliminar_usuario(request, pk):
	usuario = get_object_or_404(Usuario, pk=pk, activo=True)
	usuario.activo = False
	usuario.is_active = False
	usuario.save(update_fields=["activo", "is_active"])
	return redirect("listado_usuarios")


@require_POST
@login_required
@permission_required("diario_personal.delete_entrada", raise_exception=True)
def eliminar_entrada(request, pk):
	"""Borrado lógico: marca la entrada como eliminada y conserva su historial."""
	entrada = get_object_or_404(Entrada, pk=pk)
	if entrada.estado != Entrada.Estado.ELIMINADA:
		entrada.cambiar_estado(
			Entrada.Estado.ELIMINADA,
			request.user,
			motivo="Entrada eliminada desde el listado.",
		)
		messages.success(request, "Entrada eliminada correctamente.")
	return redirect("listado_entradas")


@require_POST
@login_required
@permission_required("diario_personal.delete_comentario", raise_exception=True)
def eliminar_comentario(request, pk):
	"""Borrado lógico: el comentario se conserva marcado como inactivo."""
	comentario = get_object_or_404(Comentario, pk=pk)
	comentario.activo = False
	comentario.save(update_fields=["activo"])
	messages.success(request, "Comentario eliminado correctamente.")
	return redirect("listado_comentarios")


@require_POST
@login_required
@permission_required("diario_personal.delete_categoria", raise_exception=True)
def eliminar_categoria(request, pk):
	"""Borrado lógico: la categoría se conserva marcada como inactiva."""
	categoria = get_object_or_404(Categoria, pk=pk)
	categoria.activo = False
	categoria.save(update_fields=["activo"])
	messages.success(request, "Categoría eliminada correctamente.")
	return redirect("listado_categorias")


class UserDetailView(LoginRequiredMixin, PermissionRequiredMixin, DetailView):
	permission_required = "diario_personal.view_usuario"
	model = Usuario
	template_name = 'diario_personal/usersViews/detail_usuario.html'
	context_object_name = 'user'


class CategoriaListView(LoginRequiredMixin, PermissionRequiredMixin, ListView):
	permission_required = "diario_personal.view_categoria"
	model = Categoria
	queryset = Categoria.objects.filter(activo=True)
	template_name = 'diario_personal/categoriasViews/categoria_list.html'
	context_object_name = 'categorias'


class CategoriaDetailView(LoginRequiredMixin, PermissionRequiredMixin, DetailView):
	permission_required = "diario_personal.view_categoria"
	model = Categoria
	queryset = Categoria.objects.filter(activo=True)
	template_name = 'diario_personal/categoriasViews/detail_categoria.html'
	context_object_name = 'categoria'


class EntradaListView(LoginRequiredMixin, PermissionRequiredMixin, ListView):
	permission_required = "diario_personal.view_entrada"
	model = Entrada
	queryset = Entrada.objects.exclude(estado=Entrada.Estado.ELIMINADA)
	template_name = 'diario_personal/entradasViews/entrada_list.html'
	context_object_name = 'entradas'


class EntradaDetailView(LoginRequiredMixin, PermissionRequiredMixin, DetailView):
	permission_required = "diario_personal.view_entrada"
	model = Entrada
	template_name = 'diario_personal/entradasViews/detail_entrada.html'
	context_object_name = 'entrada'


class EntradaUpdateView(LoginRequiredMixin, PermissionRequiredMixin, UpdateView):
	permission_required = "diario_personal.change_entrada"
	model = Entrada
	form_class = EntradaUpdateForm
	template_name = 'diario_personal/entradasViews/edit_entrada.html'
	success_url = reverse_lazy('listado_entradas')


class ComentarioListView(LoginRequiredMixin, PermissionRequiredMixin, ListView):
	permission_required = "diario_personal.view_comentario"
	model = Comentario
	queryset = Comentario.objects.filter(activo=True)
	template_name = 'diario_personal/comentariosViews/comentarios_list.html'
	context_object_name = 'comentarios'


class ComentarioDetailView(LoginRequiredMixin, PermissionRequiredMixin, DetailView):
	permission_required = "diario_personal.view_comentario"
	model = Comentario
	queryset = Comentario.objects.filter(activo=True)
	template_name = 'diario_personal/comentariosViews/detail_comentario.html'
	context_object_name = 'comentario'


# ---------------------------------------------------------------------------
# Creación
# ---------------------------------------------------------------------------

class EntradaCreateView(LoginRequiredMixin, PermissionRequiredMixin, CreateView):
	permission_required = "diario_personal.add_entrada"
	model = Entrada
	form_class = EntradaCreationForm
	template_name = 'diario_personal/entradasViews/create_entrada.html'
	success_url = reverse_lazy('listado_entradas')


class UserCreateView(LoginRequiredMixin, PermissionRequiredMixin, CreateView):
	permission_required = "diario_personal.add_usuario"
	model = Usuario
	form_class = UsuarioCreationForm
	template_name = 'diario_personal/usersViews/create_user.html'
	success_url = reverse_lazy('listado_usuarios')


class ComentarioCreateView(LoginRequiredMixin, PermissionRequiredMixin, CreateView):
	permission_required = "diario_personal.add_comentario"
	model = Comentario
	form_class = ComentarioCreationForm
	template_name = 'diario_personal/comentariosViews/create_comentario.html'
	success_url = reverse_lazy('listado_comentarios')


class CategoriaCreateView(LoginRequiredMixin, PermissionRequiredMixin, CreateView):
	permission_required = "diario_personal.add_categoria"
	model = Categoria
	form_class = CategoriaCreationForm
	template_name = 'diario_personal/categoriasViews/create_categoria.html'
	success_url = reverse_lazy('listado_categorias')


# ---------------------------------------------------------------------------
# Actualización
# ---------------------------------------------------------------------------

class UserUpdateView(LoginRequiredMixin, PermissionRequiredMixin, UpdateView):
	permission_required = "diario_personal.change_usuario"
	model = Usuario
	form_class = UsuarioUpdateForm
	template_name = 'diario_personal/usersViews/edit_usuario.html'
	success_url = reverse_lazy('listado_usuarios')


class CategoriaUpdateView(LoginRequiredMixin, PermissionRequiredMixin, UpdateView):
	permission_required = "diario_personal.change_categoria"
	model = Categoria
	form_class = CategoriaUpdateForm
	template_name = 'diario_personal/categoriasViews/edit_categorias.html'
	success_url = reverse_lazy('listado_categorias')


class ComentarioUpdateView(LoginRequiredMixin, PermissionRequiredMixin, UpdateView):
	permission_required = "diario_personal.change_comentario"
	model = Comentario
	form_class = ComentarioUpdateForm
	template_name = 'diario_personal/comentariosViews/edit_comentarios.html'
	success_url = reverse_lazy('listado_comentarios')


# ---------------------------------------------------------------------------
# Grupos y permisos
# ---------------------------------------------------------------------------

class GrupoBaseMixin(LoginRequiredMixin, PermissionRequiredMixin):
	model = Group


class ListadoGrupos(GrupoBaseMixin, ListView):
	permission_required = "auth.view_group"
	template_name = "diario_personal/grupo/lista_grupos.html"
	context_object_name = "grupos"


class CrearGrupo(GrupoBaseMixin, CreateView):
	permission_required = "auth.add_group"
	form_class = FormularioGrupo
	template_name = "diario_personal/grupo/formulario_grupo.html"
	success_url = reverse_lazy("listado_grupos")


class ActualizarGrupo(GrupoBaseMixin, UpdateView):
	permission_required = "auth.change_group"
	form_class = FormularioGrupo
	template_name = "diario_personal/grupo/formulario_grupo.html"
	success_url = reverse_lazy("listado_grupos")


class EliminarGrupo(GrupoBaseMixin, DeleteView):
	permission_required = "auth.delete_group"
	template_name = "diario_personal/grupo/eliminar_grupo.html"
	success_url = reverse_lazy("listado_grupos")


# ---------------------------------------------------------------------------
# Vistas principales y errores
# ---------------------------------------------------------------------------

@login_required
def home(request):
	"""Página de inicio con ejemplo de uso de la sesión."""
	request.session['mensaje_bienvenida'] = '¡Bienvenido!'
	mensaje_bienvenida = request.session.get('mensaje_bienvenida')
	if 'mensaje_bienvenida' in request.session:
		del request.session['mensaje_bienvenida']

	return render(
		request,
		'diario_personal/home.html',
		{'mensaje_bienvenida': mensaje_bienvenida},
	)


@login_required
def vista_protegida(request):
	"""Ejemplo de verificación manual del estado de la sesión."""
	if not request.user.is_authenticated:
		return redirect('login')
	return render(request, 'diario_personal/vista_protegida.html')


def not_found(request, exception):
	return render(request, 'diario_personal/not_found.html', status=404)


def forbidden(request, exception=None):
	return render(request, 'diario_personal/403.html', status=403)
