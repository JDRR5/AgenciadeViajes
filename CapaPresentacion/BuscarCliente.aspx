<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BuscarCliente.aspx.cs" Inherits="CapaPresentacion.BuscarCliente" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Buscar Cliente - Agencia de Viajes Don Chucho</title>
    <link href="Css/estilos.css" rel="stylesheet" />
    <link href="Css/buscar-cliente.css" rel="stylesheet" />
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

            <div class="buscar-cliente-container">
                <h1 class="section-title">Búsqueda de Clientes</h1>
                
                <!-- Formulario de búsqueda -->
                <div class="buscar-form">
                    <div class="search-container">
                        <asp:TextBox ID="txtBuscar" runat="server" 
                            CssClass="search-input" 
                            placeholder="Ingrese número de identificación o nombre del cliente">
                        </asp:TextBox>
                        <asp:Button ID="btnBuscar" runat="server" 
                            Text="Buscar" 
                            CssClass="search-button" 
                            OnClick="btnBuscar_Click" />
                    </div>
                </div>
                
                <!-- Resultados de la búsqueda -->
                <div class="resultados-container">
                    <h2 class="resultado-titulo">
                        <i class="fas fa-search" style="margin-right: 0.5rem;"></i>
                        Resultados de la búsqueda
                    </h2>
                    
                    <asp:Panel ID="pnlSinResultados" runat="server" CssClass="no-results" Visible="false">
                        <i class="fas fa-info-circle" style="font-size: 2rem; margin-bottom: 1rem; display: block;"></i>
                        <p>No se encontraron clientes que coincidan con los criterios de búsqueda.</p>
                    </asp:Panel>
                    
                    <asp:Repeater ID="rptClientes" runat="server" OnItemCommand="rptClientes_ItemCommand">
                        <ItemTemplate>
                            <div class="cliente-info">
                                <div class="cliente-cabecera" style="display: flex; justify-content: space-between; align-items: center;">
                                    <h3 style="margin: 0; color: #2196F3;">
                                        <%# Eval("NombreCompleto") %>
                                    </h3>
                                    <span class="badge" style="background: #4CAF50; color: white; padding: 0.25rem 0.75rem; border-radius: 20px; font-size: 0.85rem;">
                                        <%# Eval("TipoCliente") %>
                                    </span>
                                </div>
                                
                                <div class="cliente-detalle" style="margin-top: 1rem;">
                                    <div class="cliente-campo">
                                        <span class="etiqueta">Identificación:</span>
                                        <span class="valor"><%# Eval("Identificacion") %></span>
                                    </div>
                                    <div class="cliente-campo">
                                        <span class="etiqueta">Teléfono:</span>
                                        <span class="valor"><%# Eval("Telefono") %></span>
                                    </div>
                                    <div class="cliente-campo">
                                        <span class="etiqueta">Correo:</span>
                                        <span class="valor"><%# Eval("Email") %></span>
                                    </div>
                                    <div class="cliente-campo">
                                        <span class="etiqueta">Fecha Registro:</span>
                                        <span class="valor"><%# Convert.ToDateTime(Eval("FechaRegistro")).ToString("dd/MM/yyyy") %></span>
                                    </div>
                                </div>
                                
                                <div class="acciones-cliente">
                                    <asp:LinkButton ID="btnEditar" runat="server" 
                                        CssClass="btn btn-editar"
                                        CommandName="Editar" 
                                        CommandArgument='<%# Eval("Id") %>'>
                                        <i class="fas fa-edit"></i> Editar
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnEliminar" runat="server" 
                                        CssClass="btn btn-eliminar"
                                        CommandName="Eliminar" 
                                        CommandArgument='<%# Eval("Id") %>'
                                        OnClientClick="return confirm('¿Está seguro de que desea eliminar este cliente?');">
                                        <i class="fas fa-trash-alt"></i> Eliminar
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                    <!-- Paginación -->
                    <div class="paginacion" style="margin-top: 2rem; display: flex; justify-content: center; gap: 0.5rem;">
                        <asp:Button ID="btnAnterior" runat="server" Text="Anterior" CssClass="btn btn-secondary" />
                        <asp:Label ID="lblPaginaActual" runat="server" Text="Página 1" style="align-self: center; margin: 0 1rem;" />
                        <asp:Button ID="btnSiguiente" runat="server" Text="Siguiente" CssClass="btn btn-primary" />
                    </div>
                </div>
            </div>
            
            <!-- Mensajes para el usuario -->
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" style="margin-top: 1.5rem; padding: 1rem; border-radius: 5px;">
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
