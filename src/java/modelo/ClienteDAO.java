package modelo;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ClienteDAO {
    
    private Connection conexion;
    
    public ClienteDAO() {
        this.conexion = Conexion.getConexion();
    }
    
    public List<Cliente> listarClientes() {
        List<Cliente> clientes = new ArrayList<>();
        String sql = "SELECT idcliente, nombre, correo, password, telefono FROM clientes";
        
        try {
            Statement stmt = conexion.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                Cliente cliente = new Cliente();
                cliente.setIdCliente(rs.getInt("idcliente"));
                cliente.setNombre(rs.getString("nombre"));
                cliente.setCorreo(rs.getString("correo"));
                cliente.setPassword(rs.getString("password"));
                cliente.setTelefono(rs.getString("telefono"));
                clientes.add(cliente);
            }
            rs.close();
            stmt.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return clientes;
    }
    
    public Cliente obtenerClientePorId(int idCliente) {
        Cliente cliente = null;
        String sql = "SELECT idcliente, nombre, correo, password, telefono FROM clientes WHERE idcliente = " + idCliente;
        
        try {
            Statement stmt = conexion.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            if (rs.next()) {
                cliente = new Cliente();
                cliente.setIdCliente(rs.getInt("idcliente"));
                cliente.setNombre(rs.getString("nombre"));
                cliente.setCorreo(rs.getString("correo"));
                cliente.setPassword(rs.getString("password"));
                cliente.setTelefono(rs.getString("telefono"));
            }
            rs.close();
            stmt.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cliente;
    }
    
    public boolean insertarCliente(Cliente cliente) {
        String sql = "INSERT INTO clientes (nombre, correo, password, telefono) VALUES ('" 
                + cliente.getNombre() + "', '" 
                + cliente.getCorreo() + "', '" 
                + cliente.getPassword() + "', '" 
                + cliente.getTelefono() + "')";
        
        try {
            Statement stmt = conexion.createStatement();
            int resultado = stmt.executeUpdate(sql);
            stmt.close();
            return resultado > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean actualizarCliente(Cliente cliente) {
        String sql = "UPDATE clientes SET nombre = '" + cliente.getNombre() 
                + "', correo = '" + cliente.getCorreo() 
                + "', password = '" + cliente.getPassword() 
                + "', telefono = '" + cliente.getTelefono() 
                + "' WHERE idcliente = " + cliente.getIdCliente();
        
        try {
            Statement stmt = conexion.createStatement();
            int resultado = stmt.executeUpdate(sql);
            stmt.close();
            return resultado > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean eliminarCliente(int idCliente) {
        String sql = "DELETE FROM clientes WHERE idcliente = " + idCliente;
        
        try {
            Statement stmt = conexion.createStatement();
            int resultado = stmt.executeUpdate(sql);
            stmt.close();
            return resultado > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
