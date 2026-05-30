<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="java.util.List, com.hotel.modelo.Reserva" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/lib/header.jsp" %>

<h3>Reservas</h3>
<a href="admin?accion=panel" class="btn btn-sm btn-light mb-2">Volver</a>

<table class="table table-striped">
    <thead><tr><th>ID</th><th>Usuario</th><th>Habitación</th><th>Entrada</th><th>Salida</th><th>Total</th></tr></thead>
    <tbody>
        <c:forEach var="r" items="${reservas}">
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

<%@ include file="/lib/footer.jsp" %>
