<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="/lib/header.jsp" %>

<div class="container mt-4">
    <c:if test="${not empty param.msg}">
        <div class="alert alert-success alert-dismissible fade show text-center fw-bold" role="alert">
            ${param.msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show text-center fw-bold" role="alert">
            ${param.error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>


    <c:choose>
        <c:when test="${empty sessionScope.usuario or sessionScope.usuario.idRol != 1}">
            <div class="alert alert-danger text-center">
                Acceso restringido. Solo el administrador puede ingresar aquí.
            </div>
            <div class="text-center mt-3">
                <a href="index.jsp" class="btn btn-primary">Volver al inicio</a>
            </div>
        </c:when>

        <c:otherwise>
            <h2 class="text-center text-primary mb-4">Panel de Administración</h2>

            <!-- Resumen de totales -->
            <div class="row text-center mb-4">
                <div class="col-md-4 mb-3">
                    <div class="card border-primary shadow-sm">
                        <div class="card-body">
                            <h5>Usuarios</h5>
                            <p class="display-6">${fn:length(usuarios)}</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-3">
                    <div class="card border-success shadow-sm">
                        <div class="card-body">
                            <h5>Habitaciones</h5>
                            <p class="display-6">${fn:length(habitaciones)}</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-3">
                    <div class="card border-warning shadow-sm">
                        <div class="card-body">
                            <h5>Reservas</h5>
                            <p class="display-6">${fn:length(reservas)}</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card mb-4">
                <div class="card-header bg-primary text-white fw-bold">
                    Gestión de Usuarios
                </div>
                <div class="card-body">
                    <table class="table table-bordered align-middle text-center">
                        <thead class="table-primary">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Email</th>
                                <th>Rol</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="u" items="${usuarios}">
                                <tr>
                                    <td>${u.id}</td>
                                    <td>${u.nombre}</td>
                                    <td>${u.email}</td>
                                    <td>${u.rolNombre}</td>
                                    <td>
                                        <a href="usuario?accion=editar&id=${u.id}" class="btn btn-warning btn-sm">Editar</a>

                                        <form action="usuario" method="post" style="display:inline;">
                                            <input type="hidden" name="accion" value="cambiarRol">
                                            <input type="hidden" name="id" value="${u.id}">
                                            <input type="hidden" name="nuevoRol" value="${u.idRol == 1 ? 2 : 1}">
                                            <button type="submit" class="btn btn-info btn-sm">
                                                Cambiar a ${u.idRol == 1 ? 'Cliente' : 'Administrador'}
                                            </button>
                                        </form>

                                        <c:if test="${u.email ne 'admin@hotel.com'}">
                                            <a href="usuario?accion=eliminar&id=${u.id}" 
                                               class="btn btn-danger btn-sm"
                                               onclick="return confirm('¿Eliminar este usuario?');">Eliminar</a>
                                        </c:if>
                                        <c:if test="${u.email eq 'admin@hotel.com'}">
                                            <span class="badge bg-secondary">No se puede eliminar</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>

                </div>
            </div>

            <!-- Tabla Habitaciones -->
            <div class="card mb-4">
                <div class="card-header bg-success text-white fw-bold">
                    Habitaciones Registradas
                </div>
                <div class="card-body">
                    <table class="table table-striped table-bordered text-center align-middle">
                        <thead class="table-success">
                            <tr>
                                <th>ID</th>
                                <th>Número</th>
                                <th>Tipo</th>
                                <th>Precio</th>
                                <th>Estado</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="h" items="${habitaciones}">
                                <tr>
                                    <td>${h.id}</td>
                                    <td>${h.numero}</td>
                                    <td>${h.tipo}</td>
                                    <td>$${h.precio}</td>
                                    <td>${h.estado}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Tabla Reservas -->
            <div class="card mb-4">
                <div class="card-header bg-warning text-dark fw-bold">
                    Reservas Realizadas
                </div>
                <div class="card-body">
                    <table class="table table-striped table-bordered text-center align-middle">
                        <thead class="table-warning">
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Habitación</th>
                                <th>Entrada</th>
                                <th>Salida</th>
                                <th>Estado</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${reservas}">
                                <tr>
                                    <td>${r.id}</td>
                                    <td>${r.usuarioNombre}</td>
                                    <td>${r.habitacionNumero}</td>
                                    <td>${r.fechaInicio}</td>
                                    <td>${r.fechaFin}</td>
                                    <td>${r.estado}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
    <script>
        setTimeout(() => {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(a => {
                const bsAlert = new bootstrap.Alert(a);
                bsAlert.close();
            });
        }, 4000); 
    </script>

</div>

<%@ include file="/lib/footer.jsp" %>
