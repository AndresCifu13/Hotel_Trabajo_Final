<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="com.hotel.servicio.GestionarHotel" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/lib/header.jsp" %>
<%
    com.hotel.servicio.GestionarHotel svc = new com.hotel.servicio.GestionarHotel();
    java.util.List<com.hotel.modelo.Habitacion> habitaciones = svc.listarHabitaciones();
    request.setAttribute("habitaciones", habitaciones);
%>
<h3 class="mb-3">Habitaciones disponibles</h3>
<div class="row g-3">
    <c:forEach var="h" items="${habitaciones}">
        <c:set var="modalId" value="m${h.id}" />
        <c:set var="precioStr" value="${h.precio}" />
        <div class="col-md-4">
            <div class="card card-hover h-100 shadow-sm">
                <div class="card-body text-center">
                    <h5 class="card-title">${h.tipo} - ${h.numero}</h5>
                    <p class="card-text">Capacidad: ${h.capacidad} personas</p>
                    <p class="card-text fw-bold text-primary">$ ${precioStr} / noche</p>
                    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#${modalId}">Reservar</button>
                </div>
            </div>
        </div>
        <div class="modal fade" id="${modalId}" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form action="reserva" method="post">
                        <input type="hidden" name="accion" value="crear">
                        <input type="hidden" name="idHabitacion" value="${h.id}">
                        <div class="modal-header">
                            <h5 class="modal-title">Reservar ${h.tipo} - ${h.numero}</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <c:if test="${empty sessionScope.usuario}">
                                <div class="alert alert-warning">Debes iniciar sesión para reservar.</div>
                            </c:if>
                            <div class="row g-2">
                                <div class="col-6">
                                    <label class="form-label">Fecha de entrada</label>
                                    <input type="date" class="form-control" name="fechaEntrada" required>
                                </div>
                                <div class="col-6">
                                    <label class="form-label">Fecha de salida</label>
                                    <input type="date" class="form-control" name="fechaSalida" required>
                                </div>
                                <div class="col-12">
                                    <label class="form-label">Total (COP)</label>
                                    <input type="number" step="0.01" class="form-control" name="total" value="${precioStr}" required>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <c:choose>
                                <c:when test="${empty sessionScope.usuario}">
                                    <button class="btn btn-success" disabled>Confirmar</button>
                                </c:when>
                                <c:otherwise>
                                    <button class="btn btn-success">Confirmar</button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</div>
<%@ include file="/lib/footer.jsp" %>
