package controladores;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Cliente;
import modelo.ClienteDAO;

@WebServlet(name = "ClienteServlet", urlPatterns = {"/cliente"})
public class ClienteServlet extends HttpServlet {
    
    private final ClienteDAO clienteDAO;
    
    public ClienteServlet() {
        this.clienteDAO = new ClienteDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        
        if (accion == null) {
            accion = "listar";
        }
        
        switch (accion) {
            case "listar":
                listarClientes(request, response);
                break;
            case "nuevo":
                mostrarFormularioNuevo(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarCliente(request, response);
                break;
            default:
                listarClientes(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        
        if (accion == null) {
            response.sendRedirect("cliente?accion=listar");
            return;
        }
        
        switch (accion) {
            case "insertar":
                insertarCliente(request, response);
                break;
            case "actualizar":
                actualizarCliente(request, response);
                break;
            default:
                response.sendRedirect("cliente?accion=listar");
        }
    }
    
    private void listarClientes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setAttribute("clientes", clienteDAO.listarClientes());
        request.getRequestDispatcher("/listarClientes.jsp").forward(request, response);
    }
    
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/formularioCliente.jsp").forward(request, response);
    }
    
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int idCliente = Integer.parseInt(request.getParameter("id"));
        Cliente cliente = clienteDAO.obtenerClientePorId(idCliente);
        request.setAttribute("cliente", cliente);
        request.getRequestDispatcher("/formularioCliente.jsp").forward(request, response);
    }
    
    private void insertarCliente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String telefono = request.getParameter("telefono");
        
        Cliente cliente = new Cliente();
        cliente.setNombre(nombre);
        cliente.setCorreo(correo);
        cliente.setPassword(password);
        cliente.setTelefono(telefono);
        
        if (clienteDAO.insertarCliente(cliente)) {
            response.sendRedirect("cliente?accion=listar");
        } else {
            request.setAttribute("error", "Error al insertar el cliente");
            request.getRequestDispatcher("/formularioCliente.jsp").forward(request, response);
        }
    }
    
    private void actualizarCliente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int idCliente = Integer.parseInt(request.getParameter("idCliente"));
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String telefono = request.getParameter("telefono");
        
        Cliente cliente = new Cliente(idCliente, nombre, correo, password, telefono);
        
        if (clienteDAO.actualizarCliente(cliente)) {
            response.sendRedirect("cliente?accion=listar");
        } else {
            request.setAttribute("error", "Error al actualizar el cliente");
            request.setAttribute("cliente", cliente);
            request.getRequestDispatcher("/formularioCliente.jsp").forward(request, response);
        }
    }
    
    private void eliminarCliente(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int idCliente = Integer.parseInt(request.getParameter("id"));
        clienteDAO.eliminarCliente(idCliente);
        response.sendRedirect("cliente?accion=listar");
    }
}
