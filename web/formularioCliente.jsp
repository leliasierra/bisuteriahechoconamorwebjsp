<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Cliente"%>
<%
    Cliente cliente = (Cliente) request.getAttribute("cliente");
    boolean esEdicion = cliente != null;
    String titulo = esEdicion ? "Editar Cliente" : "Nuevo Cliente";
    String accion = esEdicion ? "actualizar" : "insertar";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= titulo %> - Bisutería</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-dark text-white">
                        <h4 class="mb-0"><%= titulo %></h4>
                    </div>
                    <div class="card-body">
                        <% if (request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger" role="alert">
                            <%= request.getAttribute("error") %>
                        </div>
                        <% } %>
                        
                        <form action="cliente" method="post">
                            <input type="hidden" name="accion" value="<%= accion %>">
                            
                            <% if (esEdicion) { %>
                            <input type="hidden" name="idCliente" value="<%= cliente.getIdCliente() %>">
                            <% } %>
                            
                            <div class="mb-3">
                                <label for="nombre" class="form-label">Nombre:</label>
                                <input type="text" class="form-control" id="nombre" name="nombre" 
                                       value="<%= esEdicion ? cliente.getNombre() : "" %>" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="correo" class="form-label">Correo:</label>
                                <input type="email" class="form-control" id="correo" name="correo" 
                                       value="<%= esEdicion ? cliente.getCorreo() : "" %>" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="password" class="form-label">Password:</label>
                                <input type="password" class="form-control" id="password" name="password" 
                                       value="<%= esEdicion ? cliente.getPassword() : "" %>" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="telefono" class="form-label">Teléfono:</label>
                                <input type="text" class="form-control" id="telefono" name="telefono" 
                                       value="<%= esEdicion ? cliente.getTelefono() : "" %>" required>
                            </div>
                            
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-primary"><%= esEdicion ? "Actualizar" : "Guardar" %></button>
                                <a href="cliente?accion=listar" class="btn btn-secondary">Cancelar</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-/MEQVaCgyWBSxLmN5L7rJQtFQkZCgKGtXmXqFq4KeP6G1i8dLcT8ME7ntH4k2u8" crossorigin="anonymous"></script>
</body>
</html>
