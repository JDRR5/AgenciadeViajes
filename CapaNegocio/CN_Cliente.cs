using System;
using System.Collections.Generic;
using System.Linq;
using System.Data;
using CapaDatos;

namespace CapaNegocio
{
    public class CN_Cliente
    {
        private CD_Cliente objCD_Cliente = new CD_Cliente();

        public List<CapaDatos.Cliente> Listar()
        {
            try
            {
                return objCD_Cliente.Listar();
            }
            catch (Exception ex)
            {
                throw new Exception("Error al listar clientes: " + ex.Message);
            }
        }

        public CapaDatos.Cliente ObtenerPorId(int idCliente)
        {
            try
            {
                return objCD_Cliente.Listar().FirstOrDefault(c => c.IdCliente == idCliente);
            }
            catch (Exception ex)
            {
                throw new Exception("Error al obtener cliente: " + ex.Message);
            }
        }

        public bool Registrar(CapaDatos.Cliente cliente, out string mensaje)
        {
            mensaje = string.Empty;
            
            if (string.IsNullOrEmpty(cliente.Nombre) || string.IsNullOrWhiteSpace(cliente.Nombre))
            {
                mensaje = "El nombre del cliente no puede estar vacío";
                return false;
            }

            if (string.IsNullOrEmpty(cliente.Apellido) || string.IsNullOrWhiteSpace(cliente.Apellido))
            {
                mensaje = "El apellido del cliente no puede estar vacío";
                return false;
            }

            if (string.IsNullOrEmpty(cliente.Identificacion) || string.IsNullOrWhiteSpace(cliente.Identificacion))
            {
                mensaje = "La identificación del cliente no puede estar vacía";
                return false;
            }

            try
            {
                return objCD_Cliente.Registrar(cliente, out mensaje);
            }
            catch (Exception ex)
            {
                mensaje = "Error al registrar el cliente: " + ex.Message;
                return false;
            }
        }

        public bool Editar(CapaDatos.Cliente cliente, out string mensaje)
        {
            mensaje = string.Empty;
            
            if (cliente.IdCliente == 0)
            {
                mensaje = "El ID del cliente no es válido";
                return false;
            }

            if (string.IsNullOrEmpty(cliente.Nombre) || string.IsNullOrWhiteSpace(cliente.Nombre))
            {
                mensaje = "El nombre del cliente no puede estar vacío";
                return false;
            }

            try
            {
                return objCD_Cliente.Editar(cliente, out mensaje);
            }
            catch (Exception ex)
            {
                mensaje = "Error al editar el cliente: " + ex.Message;
                return false;
            }
        }

        public bool Eliminar(int idCliente, out string mensaje)
        {
            try
            {
                return objCD_Cliente.Eliminar(idCliente, out mensaje);
            }
            catch (Exception ex)
            {
                mensaje = "Error al eliminar el cliente: " + ex.Message;
                return false;
            }
        }

        public DataTable BuscarCliente(string criterio)
        {
            try
            {
                var clientes = objCD_Cliente.Listar()
                    .Where(c => c.Identificacion == criterio || 
                              (c.Nombre != null && c.Nombre.IndexOf(criterio, StringComparison.OrdinalIgnoreCase) >= 0) ||
                              (c.Apellido != null && c.Apellido.IndexOf(criterio, StringComparison.OrdinalIgnoreCase) >= 0));

                // Crear DataTable con la estructura necesaria
                DataTable dt = new DataTable();
                dt.Columns.Add("IdCliente", typeof(int));
                dt.Columns.Add("Nombre", typeof(string));
                dt.Columns.Add("Apellido", typeof(string));
                dt.Columns.Add("Identificacion", typeof(string));
                dt.Columns.Add("Telefono", typeof(string));
                dt.Columns.Add("Email", typeof(string));

                // Llenar el DataTable con los resultados
                foreach (var cliente in clientes)
                {
                    dt.Rows.Add(
                        cliente.IdCliente,
                        cliente.Nombre ?? string.Empty,
                        cliente.Apellido ?? string.Empty,
                        cliente.Identificacion ?? string.Empty,
                        cliente.Telefono ?? string.Empty,
                        cliente.Email ?? string.Empty
                    );
                }

                return dt;
            }
            catch (Exception ex)
            {
                throw new Exception("Error al buscar cliente: " + ex.Message);
            }
        }
    }
}
