from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import Group, Permission

from .models import Categoria, Comentario, Entrada, Usuario


class UsuarioCreationForm(UserCreationForm):
    class Meta(UserCreationForm.Meta):
        model = Usuario
        fields = ("username", "email", "first_name", "last_name")

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["username"].label = "Nombre de usuario"
        self.fields["email"].label = "Correo electrónico"
        self.fields["first_name"].label = "Nombre"
        self.fields["last_name"].label = "Apellido"
        self.fields["password1"].label = "Contraseña"
        self.fields["password2"].label = "Confirmar contraseña"

        for field in self.fields.values():
            field.widget.attrs["class"] = "form-control"


class UsuarioUpdateForm(forms.ModelForm):
    class Meta:
        model = Usuario
        fields = ("username", "email", "first_name", "last_name")
        labels = {
            "username": "Nombre de usuario",
            "email": "Correo electrónico",
            "first_name": "Nombre",
            "last_name": "Apellido",
        }
        widgets = {
            "username": forms.TextInput(attrs={"class": "form-control"}),
            "email": forms.EmailInput(attrs={"class": "form-control"}),
            "first_name": forms.TextInput(attrs={"class": "form-control"}),
            "last_name": forms.TextInput(attrs={"class": "form-control"}),
        }


class EntradaUpdateForm(forms.ModelForm):
    class Meta:
        model = Entrada
        fields = ("titulo", "contenido", "autor", "categorias", "estado", "visibilidad")
        labels = {
            "titulo": "Título",
            "contenido": "Contenido",
            "autor": "Autor",
            "categorias": "Categorías",
            "estado": "Estado",
            "visibilidad": "Visibilidad",
        }
        widgets = {
            "titulo": forms.TextInput(attrs={"class": "form-control"}),
            "contenido": forms.Textarea(attrs={"class": "form-control", "rows": 8}),
            "autor": forms.Select(attrs={"class": "form-select"}),
            "categorias": forms.SelectMultiple(attrs={"class": "form-select"}),
            "estado": forms.Select(attrs={"class": "form-select"}),
            "visibilidad": forms.Select(attrs={"class": "form-select"}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["categorias"].queryset = Categoria.objects.filter(activo=True)


class EntradaCreationForm(forms.ModelForm):
    class Meta:
        model = Entrada
        fields = ("titulo", "contenido", "autor", "categorias", "estado", "visibilidad")
        labels = {
            "titulo": "Título",
            "contenido": "Contenido",
            "autor": "Autor",
            "categorias": "Categorías",
            "estado": "Estado",
            "visibilidad": "Visibilidad",
        }
        widgets = {
            "titulo": forms.TextInput(attrs={"class": "form-control"}),
            "contenido": forms.Textarea(attrs={"class": "form-control", "rows": 8}),
            "autor": forms.Select(attrs={"class": "form-select"}),
            "categorias": forms.SelectMultiple(attrs={"class": "form-select"}),
            "estado": forms.Select(attrs={"class": "form-select"}),
            "visibilidad": forms.Select(attrs={"class": "form-select"}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["categorias"].queryset = Categoria.objects.filter(activo=True)


class CategoriaCreationForm(forms.ModelForm):
    class Meta:
        model = Categoria
        fields = ("nombre", "descripcion")
        labels = {
            "nombre": "Nombre",
            "descripcion": "Descripción",
        }
        widgets = {
            "nombre": forms.TextInput(attrs={"class": "form-control"}),
            "descripcion": forms.Textarea(attrs={"class": "form-control", "rows": 4}),
        }

class CategoriaUpdateForm(forms.ModelForm):
    class Meta:
        model = Categoria
        fields = ("nombre", "descripcion")
        labels = {
            "nombre": "Nombre",
            "descripcion": "Descripción",
        }
        widgets = {
            "nombre": forms.TextInput(attrs={"class": "form-control"}),
            "descripcion": forms.Textarea(attrs={"class": "form-control", "rows": 4}),
        }


class ComentarioCreationForm(forms.ModelForm):
    class Meta:
        model = Comentario
        fields = ("entrada", "autor", "contenido")
        labels = {
            "entrada": "Entrada",
            "autor": "Autor",
            "contenido": "Comentario",
        }
        widgets = {
            "entrada": forms.Select(attrs={"class": "form-select"}),
            "autor": forms.Select(attrs={"class": "form-select"}),
            "contenido": forms.Textarea(attrs={"class": "form-control", "rows": 4}),
        }


class ComentarioUpdateForm(forms.ModelForm):
    class Meta:
        model = Comentario
        fields = ("entrada", "autor", "contenido")
        labels = {
            "entrada": "Entrada",
            "autor": "Autor",
            "contenido": "Comentario",
        }
        widgets = {
            "entrada": forms.Select(attrs={"class": "form-select"}),
            "autor": forms.Select(attrs={"class": "form-select"}),
            "contenido": forms.Textarea(attrs={"class": "form-control", "rows": 4}),
        }


class FormularioGrupo(forms.ModelForm):
    """Formulario para crear/editar grupos con sus permisos y usuarios."""

    permissions = forms.ModelMultipleChoiceField(
        queryset=Permission.objects.select_related("content_type").all(),
        required=False,
        widget=forms.CheckboxSelectMultiple,
        label="Permisos",
    )
    usuarios = forms.ModelMultipleChoiceField(
        queryset=Usuario.objects.filter(activo=True),
        required=False,
        widget=forms.CheckboxSelectMultiple,
        label="Usuarios",
    )

    class Meta:
        model = Group
        fields = ["name", "permissions"]
        labels = {"name": "Nombre del grupo"}
        widgets = {
            "name": forms.TextInput(attrs={"class": "form-control"}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        if self.instance.pk:
            self.fields["usuarios"].initial = self.instance.user_set.all()

    def save(self, commit=True):
        grupo = super().save(commit=commit)
        if commit:
            grupo.user_set.set(self.cleaned_data["usuarios"])
        return grupo