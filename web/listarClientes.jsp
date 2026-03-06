<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Cliente"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Clientes - Bisutería</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <div class="container mt-5">
        <h1 class="text-center mb-4">Gestión de Clientes</h1>
        
        <div class="d-flex justify-content-end mb-3">
            <a href="cliente?accion=nuevo" class="btn btn-primary">Nuevo Cliente</a>
        </div>
        
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Correo</th>
                        <th>Teléfono</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Cliente> clientes = (List<Cliente>) request.getAttribute("clientes");
                        if (clientes != null && !clientes.isEmpty()) {
                            for (Cliente c : clientes) {
                    %>
                    <tr>
                        <td><%= c.getIdCliente() %></td>
                        <td><%= c.getNombre() %></td>
                        <td><%= c.getCorreo() %></td>
                        <td><%= c.getTelefono() %></td>
                        <td>
                            <a href="cliente?accion=editar&id=<%= c.getIdCliente() %>" class="btn btn-sm btn-warning">Editar</a>
                            <a href="cliente?accion=eliminar&id=<%= c.getIdCliente() %>" class="btn btn-sm btn-danger" onclick="return confirm('¿Está seguro de eliminar este cliente?')">Eliminar</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="5" class="text-center">No hay clientes registrados</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <div class="text-center mt-3">
            <a href="index.jsp" class="btn btn-secondary">Volver al Inicio</a>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-/MEQVaCgyWBSxLmN5L7rJQtFQkZCgKGtXmXqFq4KeP6G1i8dLcT8ME7ntH4k2u8" crossorigin="anonymous"></script>
</body>
</html>
