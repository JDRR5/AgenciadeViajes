using System;
using System.Collections.Generic;
using System.Linq;

namespace CapaDatos
{
    public class CD_Cliente
    {
        private static List<CapaDatos.Cliente> _clientes = new List<CapaDatos.Cliente>();
        private static int _ultimoId = 0;

        public List<CapaDatos.Cliente> Listar()
        {
            return _clientes.ToList();
        }

        public CapaDatos.Cliente ObtenerPorId(int idCliente)
        {
            return _clientes.FirstOrDefault(c => c.IdCliente == idCliente);
        }

        public bool Registrar(CapaDatos.Cliente cliente, out string mensaje)
        {
            mensaje = string.Empty;
            
            try
            {
                if (_clientes.Any(c => c.Identificacion == cliente.Identificacion))
                {
                    mensaje = "Ya existe un cliente con esta identificación";
                    return false;
                }

                cliente.IdCliente = ++_ultimoId;
                cliente.FechaRegistro = DateTime.Now;
                _clientes.Add(cliente);
                
                mensaje = "Cliente registrado correctamente";
                return true;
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
            
            try
            {
                var clienteExistente = _clientes.FirstOrDefault(c => c.IdCliente == cliente.IdCliente);
                if (clienteExistente == null)
                {
                    mensaje = "El cliente no existe";
                    return false;
                }

                // Actualizar propiedades
                clienteExistente.Nombre = cliente.Nombre;
                clienteExistente.Apellido = cliente.Apellido;
                clienteExistente.Identificacion = cliente.Identificacion;
                clienteExistente.Telefono = cliente.Telefono;
                clienteExistente.Email = cliente.Email;
                
                mensaje = "Cliente actualizado correctamente";
                return true;
            }
            catch (Exception ex)
            {
                mensaje = "Error al actualizar el cliente: " + ex.Message;
                return false;
            }
        }

        public bool Eliminar(int idCliente, out string mensaje)
        {
            mensaje = string.Empty;
            
            try
            {
                var cliente = _clientes.FirstOrDefault(c => c.IdCliente == idCliente);
                if (cliente == null)
                {
                    mensaje = "El cliente no existe";
                    return false;
                }

                _clientes.Remove(cliente);
                mensaje = "Cliente eliminado correctamente";
                return true;
            }
            catch (Exception ex)
            {
                mensaje = "Error al eliminar el cliente: " + ex.Message;
                return false;
            }
        }

        public CapaDatos.Cliente ObtenerPorIdentificacion(string identificacion)
        {
            return _clientes.FirstOrDefault(c => c.Identificacion == identificacion);
        }
    }
}
