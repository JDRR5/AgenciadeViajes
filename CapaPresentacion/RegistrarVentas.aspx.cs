using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CapaNegocio;

namespace CapaPresentacion
{
    public partial class RegistrarVentas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarListasDesplegables();
                txtFechaViaje.Text = DateTime.Now.ToString("yyyy-MM-dd");
                txtCantidad.Text = "1";
                txtValorUnitario.Text = "0";
                txtTotal.Text = "0";
            }
        }

        private void CargarListasDesplegables()
        {
            // Cargar orígenes y destinos
            var ciudades = new List<string> { "Bogotá", "Medellín", "Cali", "Barranquilla", "Cartagena" };
            
            ddlOrigen.DataSource = ciudades;
            ddlOrigen.DataBind();
            ddlOrigen.Items.Insert(0, new ListItem("-- Seleccione origen --", ""));

            ddlDestino.DataSource = ciudades;
            ddlDestino.DataBind();
            ddlDestino.Items.Insert(0, new ListItem("-- Seleccione destino --", ""));
        }

        protected void btnBuscarCliente_Click(object sender, EventArgs e)
        {
            string criterioBusqueda = txtBuscarCliente.Text.Trim();
            if (string.IsNullOrEmpty(criterioBusqueda))
            {
                MostrarMensaje("Por favor ingrese un criterio de búsqueda.", "error");
                return;
            }

            // Usar un DataTable o diccionario para evitar exponer la entidad Cliente
            var clienteData = new CN_Cliente().BuscarCliente(criterioBusqueda);

            if (clienteData != null && clienteData.Rows.Count > 0)
            {
                var row = clienteData.Rows[0];
                string nombre = row["Nombre"].ToString();
                string apellido = row["Apellido"].ToString();
                
                lblNombreCliente.Text = $"{nombre} {apellido}";
                lblIdentificacion.Text = row["Identificacion"].ToString();
                lblTelefono.Text = row["Telefono"].ToString();
                lblEmail.Text = !string.IsNullOrEmpty(row["Email"].ToString()) ? row["Email"].ToString() : "No especificado";
                infoCliente.Visible = true;
                ViewState["IdCliente"] = Convert.ToInt32(row["IdCliente"]);
            }
            else
            {
                MostrarMensaje("No se encontró ningún cliente con los criterios de búsqueda.", "info");
                infoCliente.Visible = false;
            }
        }

        protected void btnRegistrarVenta_Click(object sender, EventArgs e)
        {
            try
            {
                if (ViewState["IdCliente"] == null)
                {
                    MostrarMensaje("Debe seleccionar un cliente primero.", "error");
                    return;
                }

                if (string.IsNullOrEmpty(ddlOrigen.SelectedValue) || string.IsNullOrEmpty(ddlDestino.SelectedValue))
                {
                    MostrarMensaje("Debe seleccionar origen y destino.", "error");
                    return;
                }

                if (ddlOrigen.SelectedValue == ddlDestino.SelectedValue)
                {
                    MostrarMensaje("El origen y el destino no pueden ser iguales.", "error");
                    return;
                }

                if (string.IsNullOrEmpty(txtFechaViaje.Text))
                {
                    MostrarMensaje("Debe seleccionar una fecha de viaje.", "error");
                    return;
                }

                if (string.IsNullOrEmpty(ddlTipoPago.SelectedValue))
                {
                    MostrarMensaje("Debe seleccionar un tipo de pago.", "error");
                    return;
                }

                string mensaje = string.Empty;
                decimal valorUnitario;
                int cantidad;
                
                if (!decimal.TryParse(txtValorUnitario.Text.Replace(".", ","), out valorUnitario) || valorUnitario <= 0)
                {
                    MostrarMensaje("Por favor ingrese un valor unitario válido.", "error");
                    return;
                }

                if (!int.TryParse(txtCantidad.Text, out cantidad) || cantidad <= 0)
                {
                    MostrarMensaje("Por favor ingrese una cantidad válida.", "error");
                    return;
                }

                decimal total = valorUnitario * cantidad;

                // Llamar al método Registrar de la capa de negocio
                bool resultado = new CN_Venta().Registrar(
                    Convert.ToInt32(ViewState["IdCliente"]),
                    DateTime.Now,
                    Convert.ToDateTime(txtFechaViaje.Text),
                    ddlOrigen.SelectedValue,
                    ddlDestino.SelectedValue,
                    cantidad,
                    valorUnitario,
                    total,
                    out mensaje
                );

                if (resultado)
                {
                    LimpiarFormulario();
                    MostrarMensaje("Venta registrada correctamente.", "success");
                }
                else
                {
                    MostrarMensaje(mensaje, "error");
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al registrar la venta: " + ex.Message, "error");
            }
        }

        private void LimpiarFormulario()
        {
            txtBuscarCliente.Text = string.Empty;
            infoCliente.Visible = false;
            ddlOrigen.SelectedIndex = 0;
            ddlDestino.SelectedIndex = 0;
            txtFechaViaje.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtCantidad.Text = "1";
            txtValorUnitario.Text = "0";
            txtTotal.Text = "0";
            ddlTipoPago.SelectedIndex = 0;
            ViewState.Remove("IdCliente");
            
            // Limpiar mensajes
            pnlMensaje.Visible = false;
            lblMensaje.Text = string.Empty;
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            pnlMensaje.Visible = true;
            lblMensaje.Text = mensaje;
            pnlMensaje.CssClass = $"message {tipo}";
        }
    }
}