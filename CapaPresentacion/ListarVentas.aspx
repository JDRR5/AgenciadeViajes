<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ListarVentas.aspx.cs" Inherits="CapaPresentacion.ListarVentas" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Listado de Ventas - Agencia de Viajes Don Chucho</title>
    <link href="Css/estilos.css" rel="stylesheet" />
    <link href="Css/listar-ventas.css" rel="stylesheet" />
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

            <div class="listar-ventas-container">
                <h1 class="section-title">Listado de Ventas</h1>
                
                <!-- Filtros de búsqueda -->
                <div class="filtros-container">
                    <h3 class="filtros-title">
                        <i class="fas fa-filter"></i>
                        Filtros de Búsqueda
                    </h3>
                    
                    <div class="filtros-form">
                        <div class="filtro-group">
                            <label for="txtFiltroCliente">Cliente</label>
                            <asp:TextBox ID="txtFiltroCliente" runat="server" 
                                CssClass="filtro-input" 
                                placeholder="Nombre o identificación">
                            </asp:TextBox>
                        </div>
                        
                        <div class="filtro-group">
                            <label for="ddlFiltroOrigen">Origen</label>
                            <asp:DropDownList ID="ddlFiltroOrigen" runat="server" CssClass="filtro-select">
                                <asp:ListItem Text="Todos los orígenes" Value="" />
                                <asp:ListItem Text="Bogotá" Value="Bogotá" />
                                <asp:ListItem Text="Medellín" Value="Medellín" />
                                <asp:ListItem Text="Cali" Value="Cali" />
                                <asp:ListItem Text="Barranquilla" Value="Barranquilla" />
                                <asp:ListItem Text="Cartagena" Value="Cartagena" />
                            </asp:DropDownList>
                        </div>
                        
                        <div class="filtro-group">
                            <label for="ddlFiltroDestino">Destino</label>
                            <asp:DropDownList ID="ddlFiltroDestino" runat="server" CssClass="filtro-select">
                                <asp:ListItem Text="Todos los destinos" Value="" />
                                <asp:ListItem Text="Bogotá" Value="Bogotá" />
                                <asp:ListItem Text="Medellín" Value="Medellín" />
                                <asp:ListItem Text="Cali" Value="Cali" />
                                <asp:ListItem Text="Barranquilla" Value="Barranquilla" />
                                <asp:ListItem Text="Cartagena" Value="Cartagena" />
                            </asp:DropDownList>
                        </div>
                        
                        <div class="filtro-group">
                            <label for="txtFechaInicio">Fecha Inicio</label>
                            <asp:TextBox ID="txtFechaInicio" runat="server" 
                                CssClass="filtro-input" 
                                TextMode="Date">
                            </asp:TextBox>
                        </div>
                        
                        <div class="filtro-group">
                            <label for="txtFechaFin">Fecha Fin</label>
                            <asp:TextBox ID="txtFechaFin" runat="server" 
                                CssClass="filtro-input" 
                                TextMode="Date">
                            </asp:TextBox>
                        </div>
                        
                        <div class="filtro-group" style="display: flex; align-items: flex-end; gap: 0.5rem; height: 100%;">
                            <asp:Button ID="btnBuscar" runat="server" 
                                Text="Buscar" 
                                CssClass="btn btn-primary" 
                                OnClick="btnBuscar_Click"
                                Style="min-width: 100px; height: 38px;" />
                            <asp:Button ID="btnLimpiarFiltros" runat="server" 
                                Text="Limpiar" 
                                CssClass="btn btn-secondary" 
                                Style="min-width: 100px; height: 38px;"
                                OnClick="btnLimpiarFiltros_Click" />
                        </div>
                    </div>
                </div>
                
                <!-- Resumen de ventas -->
                <div class="resumen-ventas" style="background: #f8f9fa; border-radius: 10px; padding: 1rem; margin-bottom: 1.5rem; display: flex; justify-content: space-between; flex-wrap: wrap; gap: 1rem;">
                    <div class="resumen-item" style="background: white; padding: 1rem; border-radius: 8px; flex: 1; min-width: 150px; box-shadow: 0 2px 4px rgba(0,0,0,0.05);">
                        <div style="font-size: 0.9rem; color: #666; margin-bottom: 0.5rem;">Total Ventas</div>
                        <div style="font-size: 1.5rem; font-weight: 600; color: #2196F3;">
                            <asp:Label ID="lblTotalVentas" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                    <div class="resumen-item" style="background: white; padding: 1rem; border-radius: 8px; flex: 1; min-width: 150px; box-shadow: 0 2px 4px rgba(0,0,0,0.05);">
                        <div style="font-size: 0.9rem; color: #666; margin-bottom: 0.5rem;">Total Recaudado</div>
                        <div style="font-size: 1.5rem; font-weight: 600; color: #4CAF50;">
                            $<asp:Label ID="lblTotalRecaudado" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                    <div class="resumen-item" style="background: white; padding: 1rem; border-radius: 8px; flex: 1; min-width: 150px; box-shadow: 0 2px 4px rgba(0,0,0,0.05);">
                        <div style="font-size: 0.9rem; color: #666; margin-bottom: 0.5rem;">Promedio por Venta</div>
                        <div style="font-size: 1.5rem; font-weight: 600; color: #FF9800;">
                            $<asp:Label ID="lblPromedioVenta" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
                
                <!-- Tabla de ventas -->
                <div class="tabla-ventas-container">
                    <div style="margin-bottom: 1rem;">
                        <h3 style="margin: 0; color: #333;">
                            <i class="fas fa-list" style="margin-right: 0.5rem; color: #2196F3;"></i>
                            Lista de Ventas
                        </h3>
                    </div>
                    
                    <asp:Panel ID="pnlSinResultados" runat="server" CssClass="no-results" Visible="false">
                        <i class="fas fa-info-circle" style="font-size: 2rem; margin-bottom: 1rem; display: block; color: #666;"></i>
                        <p>No se encontraron ventas que coincidan con los criterios de búsqueda.</p>
                    </asp:Panel>
                    
                    <div class="table-responsive">
                        <asp:GridView ID="gvVentas" runat="server" 
                            AutoGenerateColumns="False" 
                            CssClass="tabla-ventas" 
                            GridLines="None" 
                            AllowPaging="True" 
                            PageSize="10" 
                            OnPageIndexChanging="gvVentas_PageIndexChanging"
                            OnRowDataBound="gvVentas_RowDataBound"
                            EmptyDataText="No hay ventas para mostrar.">
                            <Columns>
                                <asp:BoundField DataField="Id" HeaderText="ID" />
                                <asp:BoundField DataField="FechaVenta" HeaderText="Fecha Venta" DataFormatString="{0:dd/MM/yyyy}" />
                                <asp:BoundField DataField="Cliente" HeaderText="Cliente" />
                                <asp:BoundField DataField="Origen" HeaderText="Origen" />
                                <asp:BoundField DataField="Destino" HeaderText="Destino" />
                                <asp:BoundField DataField="FechaViaje" HeaderText="Fecha Viaje" DataFormatString="{0:dd/MM/yyyy}" />
                                <asp:BoundField DataField="Cantidad" HeaderText="Cantidad" />
                                <asp:BoundField DataField="ValorUnitario" HeaderText="Valor Unitario" DataFormatString="${0:N0}" />
                                <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="${0:N0}" />
                                <asp:TemplateField HeaderText="Estado">
                                    <ItemTemplate>
                                        <span class="estado estado-<%# Eval("Estado").ToString().ToLower() %>">
                                            <%# Eval("Estado") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Acciones">
                                    <ItemTemplate>
                                        <div class="acciones-venta">
                                            <asp:LinkButton ID="btnVerDetalle" runat="server" 
                                                CssClass="btn-accion btn-ver"
                                                CommandName="VerDetalle" 
                                                CommandArgument='<%# Eval("Id") %>'
                                                ToolTip="Ver Detalle">
                                                <i class="fas fa-eye"></i>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnAnular" runat="server" 
                                                CssClass="btn-accion btn-eliminar"
                                                CommandName="Anular" 
                                                CommandArgument='<%# Eval("Id") %>'
                                                ToolTip="Anular Venta"
                                                OnClientClick="return confirm('¿Está seguro de que desea anular esta venta?');">
                                                <i class="fas fa-ban"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerStyle CssClass="paginacion" />
                            <HeaderStyle CssClass="tabla-header" />
                            <RowStyle CssClass="tabla-fila" />
                            <AlternatingRowStyle CssClass="tabla-fila-alternativa" />
                        </asp:GridView>
                    </div>
                </div>
            </div>
            
            <!-- Modal para ver detalle de venta -->
            <div class="modal" id="modalDetalleVenta" tabindex="-1" role="dialog" aria-labelledby="modalDetalleVentaLabel" aria-hidden="true" style="display: none;">
                <div class="modal-dialog" role="document" style="max-width: 800px; margin: 1.75rem auto;">
                    <div class="modal-content" style="border: none; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1);">
                        <div class="modal-header" style="padding: 1rem; border-bottom: 1px solid #e9ecef; border-top-left-radius: 10px; border-top-right-radius: 10px; background-color: #f8f9fa;">
                            <h5 class="modal-title" id="modalDetalleVentaLabel" style="margin: 0; font-size: 1.25rem; color: #333;">
                                <i class="fas fa-receipt" style="margin-right: 0.5rem; color: #2196F3;"></i>
                                Detalle de Venta
                            </h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Cerrar" style="background: none; border: none; font-size: 1.5rem; font-weight: 700; color: #6c757d; opacity: 0.5; cursor: pointer;">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body" style="padding: 1.5rem;">
                            <div id="detalleVentaContenido">
                                <!-- El contenido se cargará dinámicamente con JavaScript -->
                            </div>
                        </div>
                        <div class="modal-footer" style="padding: 1rem; border-top: 1px solid #e9ecef; display: flex; justify-content: flex-end;">
                            <button type="button" class="btn btn-secondary" data-dismiss="modal" style="padding: 0.375rem 0.75rem; font-size: 1rem; border-radius: 0.25rem; background-color: #6c757d; color: white; border: 1px solid #6c757d; cursor: pointer;">
                                <i class="fas fa-times" style="margin-right: 0.25rem;"></i> Cerrar
                            </button>
                            <button type="button" class="btn btn-primary" id="btnImprimirDetalle" style="margin-left: 0.5rem; padding: 0.375rem 0.75rem; font-size: 1rem; border-radius: 0.25rem; background-color: #007bff; color: white; border: 1px solid #007bff; cursor: pointer;">
                                <i class="fas fa-print" style="margin-right: 0.25rem;"></i> Imprimir
                            </button>
                        </div>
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
    
    <!-- Scripts para funcionalidad adicional -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script type="text/javascript">
        // Función para mostrar el modal de detalle de venta
        function mostrarDetalleVenta(detalleHtml) {
            document.getElementById('detalleVentaContenido').innerHTML = detalleHtml;
            $('#modalDetalleVenta').modal('show');
        }
        
        // Función para imprimir el detalle de la venta
        document.getElementById('btnImprimirDetalle').addEventListener('click', function() {
            var ventana = window.open('', 'PRINT', 'height=600,width=800');
            ventana.document.write('<html><head><title>Detalle de Venta</title>');
            ventana.document.write('<style>body{font-family:Arial, sans-serif; line-height:1.6; margin:20px;}</style>');
            ventana.document.write('</head><body>');
            ventana.document.write(document.getElementById('detalleVentaContenido').innerHTML);
            ventana.document.write('</body></html>');
            ventana.document.close();
            ventana.focus();
            ventana.print();
            ventana.close();
            return true;
        });
        
        // Inicializar tooltips de Bootstrap
        $(document).ready(function(){
            $('[data-toggle="tooltip"]').tooltip();
        });
    </script>
</body>
</html>
