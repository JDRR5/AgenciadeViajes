using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace CapaPresentacion
{
    public partial class BuscarCliente : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Código de inicialización
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            // Lógica para buscar clientes
            try
            {
                // Aquí iría la lógica para buscar clientes
                // Por ejemplo: rptClientes.DataSource = tuServicioDeClientes.BuscarClientes(txtBusqueda.Text);
                // rptClientes.DataBind();
            }
            catch (Exception ex)
            {
                // Manejo de errores
                ScriptManager.RegisterStartupScript(this, GetType(), "Error", $"alert('Error al buscar clientes: {ex.Message}');", true);
            }
        }

        protected void rptClientes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Seleccionar")
            {
                string idCliente = e.CommandArgument.ToString();
                // Lógica para manejar la selección del cliente
                // Por ejemplo: Response.Redirect($"DetalleCliente.aspx?id={idCliente}");
            }
        }
    }
}