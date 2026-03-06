<%-- 
    Document   : index
    Created on : 6/03/2026, 2:48:51 p.m.
    Author     : Lelia
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Bisutería Hecha con Amor</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="index.jsp">Bisutería Hecha con Amor</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="#nosotros">Nosotros</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#productos">Productos</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#contacto">Contacto</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="cliente?accion=listar">Administrar Clientes</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="bg-light py-5">
            <div class="container text-center">
                <h1 class="display-4 fw-bold">Bisutería Hecha con Amor</h1>
                <p class="lead">Joyería artesanal única y exclusiva para ti</p>
                
                <a href="cliente?accion=listar" class="btn btn-success btn-lg mt-3 ms-2">Administrar Clientes</a>
            </div>
        </header>

        <section id="nosotros" class="py-5">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h2>Sobre Nosotros</h2>
                        <p class="text-muted">
                            Somos un emprendimiento dedicado a crear piezas de bisutería únicas, 
                            elaboradas a mano con materiales de calidad y mucho amor.
                            Cada pieza es diseñada con dedicación para resaltar tu belleza y personalidad.
                        </p>
                    </div>
                    <div class="col-md-6">
                        <div class="bg-secondary text-white p-5 text-center rounded">
                            <h3>10+</h3>
                            <p class="mb-0">Años de experiencia</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section id="productos" class="py-5 bg-light">
            <div class="container">
                <h2 class="text-center mb-4">Nuestros Productos</h2>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="card h-100">
                            <div class="card-body">
                                <h5 class="card-title">Collares</h5>
                                <p class="card-text">Collares artesanales con piedras naturales, bisutería y diseños exclusivos.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card h-100">
                            <div class="card-body">
                                <h5 class="card-title">Aretes</h5>
                                <p class="card-text">Aretes de todos los estilos: elegantes, casuales, minimalistas y vibrantes.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card h-100">
                            <div class="card-body">
                                <h5 class="card-title">Pulseras</h5>
                                <p class="card-text">Pulseras personalizadas y conjuntos que complementan tu look.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section id="contacto" class="py-5">
            <div class="container">
                <h2 class="text-center mb-4">Contáctanos</h2>
                <div class="row justify-content-center">
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-body">
                                <form>
                                    <div class="mb-3">
                                        <label for="nombre" class="form-label">Nombre</label>
                                        <input type="text" class="form-control" id="nombre" placeholder="Tu nombre">
                                    </div>
                                    <div class="mb-3">
                                        <label for="email" class="form-label">Email</label>
                                        <input type="email" class="form-control" id="email" placeholder="tu@email.com">
                                    </div>
                                    <div class="mb-3">
                                        <label for="mensaje" class="form-label">Mensaje</label>
                                        <textarea class="form-control" id="mensaje" rows="3" placeholder="¿En qué podemos ayudarte?"></textarea>
                                    </div>
                                    <button type="submit" class="btn btn-primary w-100">Enviar Mensaje</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <footer class="bg-dark text-white py-4">
            <div class="container text-center">
                <p class="mb-0">&copy; 2026 Bisutería Hecha con Amor. Todos los derechos reservados.</p>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-/MEQVaCgyWBSxLmN5L7rJQtFQkZCgKGtXmXqFq4KeP6G1i8dLcT8ME7ntH4k2u8" crossorigin="anonymous"></script>
    </body>
</html>
