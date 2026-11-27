from unittest.mock import patch

from django.test import RequestFactory, SimpleTestCase

from django.urls import resolve, reverse

from .views import ComentarioUpdateView, UserCreateView, eliminar_usuario


class ComentarioUpdateViewTests(SimpleTestCase):
    def test_edit_comentario_route_uses_update_view(self):
        match = resolve(reverse("edit_comentario", kwargs={"pk": 1}))

        self.assertIs(match.func.view_class, ComentarioUpdateView)

    def test_registration_route_uses_user_create_view(self):
        match = resolve(reverse("registro"))

        self.assertIs(match.func.view_class, UserCreateView)


class UserSoftDeleteTests(SimpleTestCase):
    def setUp(self):
        self.request_factory = RequestFactory()

    @patch("diario_personal.views.redirect")
    @patch("diario_personal.views.get_object_or_404")
    def test_post_deactivates_user_without_deleting_it(self, get_object, redirect):
        user = get_object.return_value
        response = eliminar_usuario(
            self.request_factory.post("/eliminar-usuario/1/"),
            pk=1,
        )

        self.assertFalse(user.activo)
        self.assertFalse(user.is_active)
        user.save.assert_called_once_with(update_fields=["activo", "is_active"])
        redirect.assert_called_once_with("listado_usuarios")
        self.assertEqual(response, redirect.return_value)

    def test_get_is_not_allowed(self):
        response = eliminar_usuario(
            self.request_factory.get("/eliminar-usuario/1/"),
            pk=1,
        )

        self.assertEqual(response.status_code, 405)
