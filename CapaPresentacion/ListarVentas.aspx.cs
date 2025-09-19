using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace CapaPresentacion
{
    public partial class ListarVentas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarVentas();
            }
        }

        private void CargarVentas()
        {
            try
            {
                // Aquí iría la lógica para cargar las ventas
                // Por ejemplo: gvVentas.DataSource = tuServicioDeVentas.ObtenerVentas();
                // gvVentas.DataBind();
            }
            catch (Exception ex)
            {
                // Manejo de errores
                ScriptManager.RegisterStartupScript(this, GetType(), "Error", $"alert('Error al cargar las ventas: {ex.Message}');", true);
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            try
            {
                // Lógica para buscar ventas con filtros
                // string filtro = txtBusqueda.Text;
                // gvVentas.DataSource = tuServicioDeVentas.BuscarVentas(filtro);
                // gvVentas.DataBind();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "Error", $"alert('Error al buscar ventas: {ex.Message}');", true);
            }
        }

        protected void btnLimpiarFiltros_Click(object sender, EventArgs e)
        {
            try
            {
                // Limpiar los controles de búsqueda
                // txtBusqueda.Text = string.Empty;
                CargarVentas();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "Error", $"alert('Error al limpiar filtros: {ex.Message}');", true);
            }
        }

        protected void gvVentas_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            try
            {
                gvVentas.PageIndex = e.NewPageIndex;
                CargarVentas();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "Error", $"alert('Error al cambiar de página: {ex.Message}');", true);
            }
        }

        protected void gvVentas_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Puedes personalizar las filas del GridView aquí
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Ejemplo: Cambiar el color de fondo de las filas alternas
                if (e.Row.RowIndex % 2 == 0)
                {
                    e.Row.BackColor = System.Drawing.Color.White;
                }
                else
                {
                    e.Row.BackColor = System.Drawing.Color.LightGray;
                }
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Necesario para la exportación a Excel
            // No es necesario hacer nada aquí
        }
    }
}