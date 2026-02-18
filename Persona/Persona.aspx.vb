Public Class Persona
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub BtnGuardar_Click(sender As Object, e As EventArgs)
        Dim persona As New Models.Persona()
        'Validar campos obligatorios
        If TxtFechaNacimiento.Text = "" Then

            lblResultado.Text = "Debe ingresar los campos obligatorios"
            Return
        End If

        persona.Nombre = TxtNombre.Text.Trim()
        persona.Apellidos = TextApellidos.Text.Trim()
        persona.TipoDocumento = DdlTipoDocumento.Text.Trim()
        persona.NumeroDocumento = TextDocumento.Text.Trim()
        persona.FechaNacimiento = TxtFechaNacimiento.Text.Trim()
        persona.Correo = TxtCorreo.Text.Trim()

        lblResultado.Text = persona.Resumen
    End Sub
End Class