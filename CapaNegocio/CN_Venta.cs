using System;
using CapaDatos;

namespace CapaNegocio
{
    public class CN_Venta
    {
        private CD_Venta objCD_Venta = new CD_Venta();

        public bool Registrar(
            int idCliente,
            DateTime fechaVenta,
            DateTime fechaViaje,
            string origen,
            string destino,
            int cantidad,
            decimal valorUnitario,
            decimal total,
            out string mensaje)
        {
            try
            {
                // Validaciones de negocio
                if (idCliente <= 0)
                {
                    mensaje = "Debe seleccionar un cliente válido";
                    return false;
                }

                if (fechaViaje < DateTime.Today)
                {
                    mensaje = "La fecha de viaje no puede ser anterior a la fecha actual";
                    return false;
                }

                if (string.IsNullOrEmpty(origen) || string.IsNullOrEmpty(destino))
                {
                    mensaje = "Debe especificar origen y destino";
                    return false;
                }

                if (origen == destino)
                {
                    mensaje = "El origen y el destino no pueden ser iguales";
                    return false;
                }

                if (cantidad <= 0 || valorUnitario <= 0 || total <= 0)
                {
                    mensaje = "La cantidad, valor unitario y total deben ser mayores a cero";
                    return false;
                }

                // Llamar a la capa de datos
                return objCD_Venta.Registrar(
                    idCliente,
                    fechaVenta,
                    fechaViaje,
                    origen,
                    destino,
                    cantidad,
                    valorUnitario,
                    total,
                    out mensaje
                );
            }
            catch (Exception ex)
            {
                mensaje = "Error al registrar la venta: " + ex.Message;
                return false;
            }
        }
    }
}
