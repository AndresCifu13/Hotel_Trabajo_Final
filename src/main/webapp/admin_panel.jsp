<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="java.util.List, com.hotel.modelo.Reserva" %>
<%@ include file="/lib/header.jsp" %>

<h3 class="mb-3 text-primary">Panel de Administración</h3>

<p>
    <a href="admin?accion=usuarios" class="btn btn-sm btn-outline-primary">Gestionar usuarios</a>
    <a href="admin?accion=reservas" class="btn btn-sm btn-outline-secondary">Ver reservas</a>
</p>

<h5>Últimas reservas</h5>
<c:if test="${not empty ultimasReservas}">
    <table class="table table-striped">
        <thead><tr><th>ID</th><th>Usuario</th><th>Habitación</th><th>Entrada</th><th>Salida</th><th>Total</th></tr></thead>
        <tbody>
            <c:forEach var="r" items="${ultimasReservas}">
                <tr>
                    <td>${r.id}</td>
                    <td>${r.usuarioNombre}</td>
                    <td>${r.habitacionNumero}</td>
                    <td>${r.fechaEntrada}</td>
                    <td>${r.fechaSalida}</td>
                    <td>${r.total}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</c:if>

<%@ include file="/lib/footer.jsp" %>
