<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CapaPresentacion.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Inicio - Agencia de Viajes Don Chucho</title>
    <link href="Css/estilos.css" rel="stylesheet" />
</head>
<body>
    <div class="app-container">
        <form id="form1" runat="server">
            <div class="brand">
                <h1>Agencia de Viajes Don Chucho</h1>
                <p class="tagline">¡Tu viaje comienza aquí!</p>
            </div>

            <div class="links">
                <asp:LinkButton ID="btnRegistrarCliente" runat="server" 
                    CssClass="btn btn-primary" 
                    PostBackUrl="~/RegistrarCliente.aspx">
                    <i class="fas fa-user-plus"></i> Registrar Cliente
                </asp:LinkButton>
                
                <asp:LinkButton ID="btnBuscarCliente" runat="server" 
                    CssClass="btn btn-secondary" 
                    PostBackUrl="~/BuscarCliente.aspx">
                    <i class="fas fa-search"></i> Buscar Cliente
                </asp:LinkButton>
                
                <asp:LinkButton ID="btnRegistrarVentas" runat="server" 
                    CssClass="btn btn-primary" 
                    PostBackUrl="~/RegistrarVentas.aspx">
                    <i class="fas fa-ticket-alt"></i> Registrar Venta
                </asp:LinkButton>
                
                <asp:LinkButton ID="btnListarVentas" runat="server" 
                    CssClass="btn btn-secondary" 
                    PostBackUrl="~/ListarVentas.aspx">
                    <i class="fas fa-list"></i> Listar Ventas
                </asp:LinkButton>
            </div>
        </form>

        <footer class="footer">
            <div class="footer-content">
                <p class="footer-text">&copy; 2025 Desarrollado por: <span class="team-names">Farley, Alejandro, Yesid, Jaime</span></p>
            </div>
        </footer>
    </div>
    
    <!-- Font Awesome para iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</body>
</html>
