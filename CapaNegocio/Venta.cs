using System;

namespace CapaNegocio
{
    public class Venta
    {
        public int IdVenta { get; set; }
        public int IdCliente { get; set; }
        public DateTime FechaVenta { get; set; }
        public DateTime FechaViaje { get; set; }
        public string Origen { get; set; }
        public string Destino { get; set; }
        public decimal ValorTiquete { get; set; }
        
        // Propiedades de navegación
        public Cliente Cliente { get; set; }
        
        // CONTINUAR A PARTIR DE AQUÍ
    }
}
