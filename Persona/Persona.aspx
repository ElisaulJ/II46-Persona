<%@ Page Title="Persona" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Persona.aspx.vb" Inherits="Persona.Persona" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


    <div class="form-group">
        <asp:Label ID="Label5" runat="server" Text="Tipo Documento" CssClass="control-labl"></asp:Label>
        <asp:DropDownList ID="DdlTipoDocumento" runat="server" CssClass="form-control">
            <asp:ListItem Text="Seleccione un tipo de documento" Value="" />
            <asp:ListItem Text="Cedula Fisica" Value="1"></asp:ListItem>
            <asp:ListItem Text="Cedula Juridica" Value="2" />
            <asp:ListItem Text="Pasaporte" Value="3" />
        </asp:DropDownList>
    </div>

    <%--Validacion de tipo documento--%>
    <asp:RequiredFieldValidator ID="rfvTipoDocumento" runat="server"
        ErrorMessage="Es necesario seleccionar un tipo de documento"
        ControlToValidate="DdlTipoDocumento" Display="Dynamic"></asp:RequiredFieldValidator>

    <div class="form-group">
        <asp:Label ID="Label6" runat="server" Text="Documento" CssClass="control-labl"></asp:Label>
        <asp:TextBox ID="TextDocumento" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <%--Validacion de documento--%>
    <asp:RequiredFieldValidator ID="rfvDocumento" runat="server"
        ErrorMessage="Es necesario indicar numero de documento"
        ControlToValidate="TextDocumento" Display="Dynamic"></asp:RequiredFieldValidator>

    <div class="form-group">
        <asp:Label ID="Label1" runat="server" Text="Nombre" CssClass="control-labl"></asp:Label>
        <asp:TextBox ID="TxtNombre" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <%--Validacion de Nombre--%>
    <asp:RequiredFieldValidator ID="rfvNombre" runat="server"
        ErrorMessage="Es necesario indicar el nombre"
        ControlToValidate="TxtNombre" Display="Dynamic"></asp:RequiredFieldValidator>

    <div class="form-group">
        <asp:Label ID="Label2" runat="server" Text="Apellidos" CssClass="control-labl"></asp:Label>
        <asp:TextBox ID="TextApellidos" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <%--Validacion de Apellido--%>
    <asp:RequiredFieldValidator ID="rfvApellidos" runat="server"
        ErrorMessage="Es necesario indicar los apellido"
        ControlToValidate="TextApellidos" Display="Dynamic"></asp:RequiredFieldValidator>

    <div class="form-group">
        <asp:Label ID="lblFechaNacimiento" runat="server" Text="Fecha Nacimiento" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="TxtFechaNacimiento" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
    </div>

    <%--Validacion de fecha--%>
    <asp:RequiredFieldValidator ID="rfvFechaNacimiento" runat="server"
        ErrorMessage="Es necesario indicar la fecha de nacimiento"
        ControlToValidate="TxtFechaNacimiento" Display="Dynamic"></asp:RequiredFieldValidator>

    <div class="form-group">
        <asp:Label ID="Label4" runat="server" Text="Correo" CssClass="control-labl"></asp:Label>
        <asp:TextBox ID="TxtCorreo" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <%--Validacion de Correo--%>
    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server"
        ErrorMessage="Es necesario indicar el correo"
        ControlToValidate="TxtCorreo" Display="Dynamic"></asp:RequiredFieldValidator>

    <asp:Button ID="BtnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary my-2" OnClick="BtnGuardar_Click" />

    <asp:Label ID="lblResultado" runat="server" Text="" CssClass="control-labl"></asp:Label>
</asp:Content>
