using System;
using System.Collections.Generic;
using System.Linq;

namespace CapaDatos
{
    public class CD_Venta
    {
        private static List<Venta> _ventas = new List<Venta>();
        private static int _ultimoId = 0;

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
            mensaje = string.Empty;
            
            try
            {
                var venta = new Venta
                {
                    IdVenta = ++_ultimoId,
                    IdCliente = idCliente,
                    FechaVenta = fechaVenta,
                    FechaViaje = fechaViaje,
                    Origen = origen,
                    Destino = destino,
                    Cantidad = cantidad,
                    ValorUnitario = valorUnitario,
                    Total = total
                };

                _ventas.Add(venta);
                mensaje = "Venta registrada correctamente";
                return true;
            }
            catch (Exception ex)
            {
                mensaje = "Error al registrar la venta: " + ex.Message;
                return false;
            }
        }

        public List<Venta> Listar()
        {
            return _ventas.ToList();
        }

        public Venta ObtenerPorId(int idVenta)
        {
            return _ventas.FirstOrDefault(v => v.IdVenta == idVenta);
        }

        public List<Venta> ObtenerPorCliente(int idCliente)
        {
            return _ventas.Where(v => v.IdCliente == idCliente).ToList();
        }
    }
}
