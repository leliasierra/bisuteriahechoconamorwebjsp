package modelo;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.Statement;

public class Cliente {
    private int idCliente;
    private String nombre;
    private String correo;
    private String password;
    private String telefono;

    public Cliente() {
        crearTabla();
    }

    public Cliente(int idCliente, String nombre, String correo, String password, String telefono) {
        this.idCliente = idCliente;
        this.nombre = nombre;
        this.correo = correo;
        this.password = password;
        this.telefono = telefono;
    }

    private void crearTabla() {
        String sql = "CREATE TABLE IF NOT EXISTS clientes ("
                + "idcliente INT AUTO_INCREMENT PRIMARY KEY, "
                + "nombre VARCHAR(100) NOT NULL, "
                + "correo VARCHAR(100) NOT NULL UNIQUE, "
                + "password VARCHAR(255) NOT NULL, "
                + "telefono VARCHAR(20) NOT NULL, "
                + "fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP)";
        
        try {
            Connection conexion = Conexion.getConexion();
            Statement stmt = conexion.createStatement();
            stmt.execute(sql);
            stmt.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }
}
