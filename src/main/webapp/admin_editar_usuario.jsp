<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="com.hotel.modelo.Usuario" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/lib/header.jsp" %>

<c:if test="${empty usuarioEditar}">
    <div class="alert alert-warning">Usuario no encontrado.</div>
</c:if>

<c:if test="${not empty usuarioEditar}">
    <h3>Editar usuario</h3>
    <form action="admin" method="post">
        <input type="hidden" name="accion" value="actualizarUsuario"/>
        <input type="hidden" name="id" value="${usuarioEditar.id}"/>

        <div class="mb-2">
            <label>Nombre</label>
            <input class="form-control" name="nombre" value="${usuarioEditar.nombre}" required/>
        </div>

        <div class="mb-2">
            <label>Email</label>
            <input class="form-control" name="email" value="${usuarioEditar.email}" required/>
        </div>

        <div class="mb-2">
            <label>Teléfono</label>
            <input class="form-control" name="telefono" value="${usuarioEditar.telefono}"/>
        </div>

        <div class="mb-2">
            <label>Documento</label>
            <input class="form-control" name="documento" value="${usuarioEditar.documento}"/>
        </div>

        <div class="mb-2">
            <label>Rol</label>
            <select class="form-select" name="id_rol">
                <option value="1" ${usuarioEditar.idRol==1 ? 'selected' : ''}>Administrador</option>
                <option value="2" ${usuarioEditar.idRol==2 ? 'selected' : ''}>Cliente</option>
            </select>
        </div>

        <button class="btn btn-success">Guardar</button>
        <a href="admin?accion=usuarios" class="btn btn-secondary">Cancelar</a>
    </form>
</c:if>

<%@ include file="/lib/footer.jsp" %>
