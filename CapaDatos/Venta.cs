using System;

namespace CapaDatos
{
    public class Venta
    {
        public int IdVenta { get; set; }
        public int IdCliente { get; set; }
        public DateTime FechaVenta { get; set; }
        public DateTime FechaViaje { get; set; }
        public string Origen { get; set; }
        public string Destino { get; set; }
        public int Cantidad { get; set; }
        public decimal ValorUnitario { get; set; }
        public decimal Total { get; set; }
    }
}
