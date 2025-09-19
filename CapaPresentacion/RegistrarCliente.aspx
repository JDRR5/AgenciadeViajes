<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrarCliente.aspx.cs" Inherits="CapaPresentacion.RegistrarCliente" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Registrar Cliente - Agencia de Viajes Don Chucho</title>
    <link href="Css/estilos.css" rel="stylesheet" />
    <link href="Css/registrar-cliente.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</head>
<body>
    <div class="app-container">
        <form id="form1" runat="server">
            <!-- Botón de regreso al menú principal -->
            <div style="margin-bottom: 1.5rem;">
                <a href="Default.aspx" class="btn btn-secondary" style="display: inline-flex; align-items: center; text-decoration: none;">
                    <i class="fas fa-arrow-left" style="margin-right: 0.5rem;"></i> Volver al Menú
                </a>
            </div>

            <div class="registro-cliente-container">
                <h1 class="section-title">Registro de Cliente</h1>
                
                <div class="form-container">
                    <div class="form-row">
                        <div class="form-field">
                            <label for="txtIdentificacion">Identificación *</label>
                            <asp:TextBox ID="txtIdentificacion" runat="server" CssClass="form-control" placeholder="Número de identificación" required></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvIdentificacion" runat="server" 
                                ControlToValidate="txtIdentificacion" 
                                ErrorMessage="La identificación es requerida" 
                                CssClass="validator" 
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="form-field">
                            <label for="txtNombre">Nombres *</label>
                            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Nombres completos" required></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" 
                                ControlToValidate="txtNombre" 
                                ErrorMessage="El nombre es requerido" 
                                CssClass="validator" 
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-field">
                            <label for="txtApellido">Apellidos *</label>
                            <asp:TextBox ID="txtApellido" runat="server" CssClass="form-control" placeholder="Apellidos completos" required></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvApellido" runat="server" 
                                ControlToValidate="txtApellido" 
                                ErrorMessage="El apellido es requerido" 
                                CssClass="validator" 
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="form-field">
                            <label for="txtTelefono">Teléfono *</label>
                            <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control" 
                                placeholder="Número de teléfono" TextMode="Phone" required></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" 
                                ControlToValidate="txtTelefono" 
                                ErrorMessage="El teléfono es requerido" 
                                CssClass="validator" 
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revTelefono" runat="server" 
                                ControlToValidate="txtTelefono"
                                ValidationExpression="^[0-9]{7,15}$"
                                ErrorMessage="Ingrese un número de teléfono válido" 
                                CssClass="validator" 
                                Display="Dynamic">
                            </asp:RegularExpressionValidator>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-field">
                            <label for="txtEmail">Correo Electrónico</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                placeholder="correo@ejemplo.com" TextMode="Email"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                                ControlToValidate="txtEmail"
                                ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                                ErrorMessage="Ingrese un correo electrónico válido" 
                                CssClass="validator" 
                                Display="Dynamic">
                            </asp:RegularExpressionValidator>
                        </div>
                        
                        <div class="form-field">
                            <label for="ddlTipoCliente">Tipo de Cliente</label>
                            <asp:DropDownList ID="ddlTipoCliente" runat="server" CssClass="form-control">
                                <asp:ListItem Text="-- Seleccione --" Value="" />
                                <asp:ListItem Text="Nuevo" Value="Nuevo" />
                                <asp:ListItem Text="Frecuente" Value="Frecuente" />
                                <asp:ListItem Text="VIP" Value="VIP" />
                            </asp:DropDownList>
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="btn-cancelar" />
                        <asp:Button ID="btnGuardar" runat="server" Text="Guardar Cliente" CssClass="btn-submit" />
                    </div>
                </div>
            </div>
            
            <!-- Mensajes de confirmación o error -->
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="message">
                <asp:Label ID="lblMensaje" runat="server" Text=""></asp:Label>
            </asp:Panel>
        </form>
        
        <footer class="footer">
            <div class="footer-content">
                <p class="footer-text">&copy; 2025 Desarrollado por: <span class="team-names">Farley, Alejandro, Yesid, Jaime</span></p>
            </div>
        </footer>
    </div>
</body>
</html>
