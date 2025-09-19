<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrarVentas.aspx.cs" Inherits="CapaPresentacion.RegistrarVentas" %>
<%@ OutputCache Duration="1" Location="None" NoStore="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Registrar Venta - Agencia de Viajes Don Chucho</title>
    <link href="Css/estilos.css" rel="stylesheet" />
    <link href="Css/registrar-venta.css" rel="stylesheet" />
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

            <div class="registro-venta-container">
                <h1 class="section-title">Registro de Venta</h1>
                
                <div class="venta-form">
                    <!-- Sección de búsqueda de cliente -->
                    <div class="buscar-cliente-section">
                        <h3 class="section-subtitle">
                            <i class="fas fa-user-tag"></i>
                            Datos del Cliente
                        </h3>
                        
                        <div class="search-container" style="margin-bottom: 1rem;">
                            <asp:TextBox ID="txtBuscarCliente" runat="server" 
                                CssClass="search-input" 
                                placeholder="Buscar cliente por identificación o nombre">
                            </asp:TextBox>
                            <asp:Button ID="btnBuscarCliente" runat="server" 
                                Text="Buscar" 
                                CssClass="search-button" 
                                OnClick="btnBuscarCliente_Click" />
                        </div>
                        
                        <div id="infoCliente" runat="server" visible="false" style="background: white; padding: 1rem; border-radius: 5px; margin-top: 1rem;">
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 0.5rem;">
                                <h4 style="margin: 0; color: #333;">
                                    <asp:Label ID="lblNombreCliente" runat="server" Text=""></asp:Label>
                                </h4>
                                <span class="badge" style="background: #4CAF50; color: white; padding: 0.2rem 0.6rem; border-radius: 15px; font-size: 0.8rem;">
                                    <asp:Label ID="lblTipoCliente" runat="server" Text=""></asp:Label>
                                </span>
                            </div>
                            <div style="color: #555; font-size: 0.9rem;">
                                <div><i class="fas fa-id-card" style="width: 20px;"></i> <asp:Label ID="lblIdentificacion" runat="server" Text=""></asp:Label></div>
                                <div><i class="fas fa-phone" style="width: 20px;"></i> <asp:Label ID="lblTelefono" runat="server" Text=""></asp:Label></div>
                                <div><i class="fas fa-envelope" style="width: 20px;"></i> <asp:Label ID="lblEmail" runat="server" Text=""></asp:Label></div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Sección de detalles de la venta -->
                    <div style="margin-top: 2rem;">
                        <h3 class="section-subtitle">
                            <i class="fas fa-ticket-alt"></i>
                            Detalles del Viaje
                        </h3>
                        
                        <div class="form-grid">
                            <div class="form-group">
                                <label for="ddlOrigen">Origen *</label>
                                <div class="select-wrapper">
                                    <asp:DropDownList ID="ddlOrigen" runat="server" CssClass="form-control" required>
                                    </asp:DropDownList>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvOrigen" runat="server" 
                                    ControlToValidate="ddlOrigen" 
                                    ErrorMessage="Seleccione el origen" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label for="ddlDestino">Destino *</label>
                                <div class="select-wrapper">
                                    <asp:DropDownList ID="ddlDestino" runat="server" CssClass="form-control" required>
                                    </asp:DropDownList>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvDestino" runat="server" 
                                    ControlToValidate="ddlDestino" 
                                    ErrorMessage="Seleccione el destino" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                                <asp:CompareValidator ID="cvOrigenDestino" runat="server" 
                                    ControlToValidate="ddlDestino" 
                                    ControlToCompare="ddlOrigen" 
                                    Operator="NotEqual" 
                                    ErrorMessage="El destino debe ser diferente al origen" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:CompareValidator>
                            </div>
                            
                            <div class="form-group">
                                <label for="txtFechaViaje">Fecha de Viaje *</label>
                                <asp:TextBox ID="txtFechaViaje" runat="server" 
                                    CssClass="form-control" 
                                    TextMode="Date" 
                                    required>
                                </asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvFechaViaje" runat="server" 
                                    ControlToValidate="txtFechaViaje" 
                                    ErrorMessage="Seleccione la fecha de viaje" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label for="txtCantidad">Cantidad de Pasajes *</label>
                                <asp:TextBox ID="txtCantidad" runat="server" 
                                    CssClass="form-control" 
                                    TextMode="Number" 
                                    min="1" 
                                    value="1" 
                                    required>
                                </asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvCantidad" runat="server" 
                                    ControlToValidate="txtCantidad" 
                                    ErrorMessage="Ingrese la cantidad" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                                <asp:RangeValidator ID="rvCantidad" runat="server" 
                                    ControlToValidate="txtCantidad" 
                                    Type="Integer" 
                                    MinimumValue="1" 
                                    MaximumValue="20" 
                                    ErrorMessage="La cantidad debe estar entre 1 y 20" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RangeValidator>
                            </div>
                            
                            <div class="form-group">
                                <label for="txtValorUnitario">Valor Unitario *</label>
                                <div class="input-group">
                                    <span class="input-group-text">$</span>
                                    <asp:TextBox ID="txtValorUnitario" runat="server" 
                                        CssClass="form-control" 
                                        TextMode="Number" 
                                        min="10000" 
                                        step="1000" 
                                        required>
                                    </asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvValorUnitario" runat="server" 
                                    ControlToValidate="txtValorUnitario" 
                                    ErrorMessage="Ingrese el valor unitario" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label for="txtTotal">Total *</label>
                                <div class="input-group">
                                    <span class="input-group-text">$</span>
                                    <asp:TextBox ID="txtTotal" runat="server" 
                                        CssClass="form-control" 
                                        ReadOnly="true"
                                        Text="0">
                                    </asp:TextBox>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label for="ddlTipoPago">Tipo de Pago *</label>
                                <div class="select-wrapper">
                                    <asp:DropDownList ID="ddlTipoPago" runat="server" CssClass="form-control" required>
                                        <asp:ListItem Text="-- Seleccione tipo de pago --" Value="" />
                                        <asp:ListItem Text="Efectivo" Value="Efectivo" />
                                        <asp:ListItem Text="Tarjeta Crédito" Value="Tarjeta Credito" />
                                        <asp:ListItem Text="Tarjeta Débito" Value="Tarjeta Debito" />
                                        <asp:ListItem Text="Transferencia" Value="Transferencia" />
                                    </asp:DropDownList>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvTipoPago" runat="server" 
                                    ControlToValidate="ddlTipoPago" 
                                    ErrorMessage="Seleccione el tipo de pago" 
                                    CssClass="validator" 
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>
                        </div>
                        
                        <!-- Sección de total -->
                        <div class="total-section">
                            <span class="total-label">Total a Pagar:</span>
                            <span class="total-amount">
                                $<asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
                            </span>
                        </div>
                        
                        <!-- Botones de acción -->
                        <div class="form-actions">
                            <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="btn btn-limpiar" />
                            <asp:Button ID="btnGuardar" runat="server" Text="Registrar Venta" CssClass="btn-submit" OnClick="btnRegistrarVenta_Click" />
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Mensajes para el usuario -->
            <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="message" style="margin-top: 1.5rem;">
                <asp:Label ID="lblMensaje" runat="server" Text=""></asp:Label>
            </asp:Panel>
        </form>
        
        <footer class="footer">
            <div class="footer-content">
                <p class="footer-text">&copy; 2025 Desarrollado por: <span class="team-names">Farley, Alejandro, Yesid, Jaime</span></p>
            </div>
        </footer>
    </div>
    
    <!-- Script para el cálculo del total y validación de fechas -->
    <script type="text/javascript">
        // Función para formatear números con separadores de miles
        function formatNumber(input) {
            // Obtener el valor actual y limpiar caracteres no numéricos excepto comas
            let value = input.value.replace(/[^\d,]/g, '');
            
            // Si hay una coma, manejar como decimal
            if (value.includes(',')) {
                let parts = value.split(',');
                // Asegurar que solo haya una coma
                value = parts[0].replace(/\D/g, '') + ',' + parts.slice(1).join('');
                // Limitar a 2 decimales
                let decimalPart = value.split(',')[1] || '';
                if (decimalPart.length > 2) {
                    value = value.substring(0, value.length - (decimalPart.length - 2));
                }
            } else if (value.length > 0) {
                // Si no hay decimales, formatear como número entero
                value = value.replace(/\D/g, '');
            }
            
            // Solo actualizar si el valor cambió
            if (input.value !== value) {
                input.value = value;
            }
            
            return value;
        }
        
        // Función para calcular el total
        function calcularTotal() {
            try {
                let cantidad = parseFloat(document.getElementById('<%= txtCantidad.ClientID %>').value) || 0;
                let valorUnitarioStr = document.getElementById('<%= txtValorUnitario.ClientID %>').value;
                
                // Convertir el valor unitario a número, manejando correctamente los puntos y comas
                let valorUnitario = parseFloat(valorUnitarioStr.replace(/\./g, '').replace(',', '.')) || 0;
                
                let total = cantidad * valorUnitario;
                
                // Actualizar el campo de total con formato de moneda
                document.getElementById('<%= txtTotal.ClientID %>').value = total.toLocaleString('es-CO');
            } catch (e) {
                console.error('Error al calcular el total:', e);
            }
        }
        
        // Función para inicializar la página
        function inicializarPagina() {
            // Establecer la fecha mínima como hoy
            var today = new Date();
            var dd = String(today.getDate()).padStart(2, '0');
            var mm = String(today.getMonth() + 1).padStart(2, '0');
            var yyyy = today.getFullYear();
            today = yyyy + '-' + mm + '-' + dd;
            
            var fechaInput = document.getElementById('<%= txtFechaViaje.ClientID %>');
            if (fechaInput) {
                fechaInput.min = today;
                // Si no hay fecha seleccionada, establecer la de hoy
                if (!fechaInput.value) {
                    fechaInput.value = today;
                }
            }
            
            // Asignar eventos para el cálculo del total
            var cantidadInput = document.getElementById('<%= txtCantidad.ClientID %>');
            var valorUnitarioInput = document.getElementById('<%= txtValorUnitario.ClientID %>');
            
            if (cantidadInput) {
                cantidadInput.addEventListener('input', calcularTotal);
            }
            
            if (valorUnitarioInput) {
                valorUnitarioInput.addEventListener('input', function() {
                    formatNumber(this);
                    calcularTotal();
                });
            }
            
            // Calcular total inicial
            calcularTotal();
        }
        
        // Inicializar cuando el DOM esté completamente cargado
        document.addEventListener('DOMContentLoaded', inicializarPagina);
    </script>
</body>
</html>