<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="com.hotel.dao.ReservaDAO" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/lib/header.jsp" %>
<c:if test="${empty sessionScope.usuario}">
    <div class="alert alert-warning">Debes iniciar sesión.</div>
</c:if>
<c:if test="${not empty sessionScope.usuario}">
    <h3 class="mb-3">Mi perfil</h3>
    <div class="row">
        <div class="col-md-5">
            <div class="card mb-3 shadow-sm">
                <div class="card-body">
                    <p><b>Nombre:</b> ${sessionScope.usuario.nombre}</p>
                    <p><b>Email:</b> ${sessionScope.usuario.email}</p>
                    <p><b>Teléfono:</b> ${sessionScope.usuario.telefono}</p>
                    <p><b>Documento:</b> ${sessionScope.usuario.documento}</p>
                    <p><b>Rol:</b> ${sessionScope.usuario.rolNombre}</p>
                </div>
            </div>
        </div>
        <div class="col-md-7">
            <h5>Mis reservas</h5>
            <%
                com.hotel.dao.ReservaDAO rdao = new com.hotel.dao.ReservaDAO();
                com.hotel.modelo.Usuario u = (com.hotel.modelo.Usuario) session.getAttribute("usuario");
                java.util.List<com.hotel.modelo.Reserva> reservas = rdao.listarPorUsuario(u.getId());
                request.setAttribute("misReservas", reservas);
            %>
            <c:if test="${empty misReservas}">
                <div class="alert alert-info">Aún no tienes reservas.</div>
            </c:if>
            <c:if test="${not empty misReservas}">
                <div class="table-responsive">
                    <table class="table table-striped">
                        <thead>
                            <tr><th>ID</th><th>Habitación</th><th>Entrada</th><th>Salida</th><th>Total</th><th>Creada</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${misReservas}">
                                <tr>
                                    <td>${r.id}</td>
                                    <td>${r.habitacionNumero}</td>
                                    <td>${r.fechaEntrada}</td>
                                    <td>${r.fechaSalida}</td>
                                    <td>${r.total}</td>
                                    <td>${r.fechaReserva}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
        </div>
    </div>
</c:if>
<%@ include file="/lib/footer.jsp" %>
