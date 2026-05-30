<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ page import="java.util.List, com.hotel.modelo.Usuario" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/lib/header.jsp" %>

<h3>Usuarios</h3>
<p><a href="admin?accion=panel" class="btn btn-light btn-sm">Volver</a></p>

<table class="table table-hover">
    <thead>
        <tr><th>ID</th><th>Nombre</th><th>Email</th><th>Teléfono</th><th>Documento</th><th>Rol</th><th>Acciones</th></tr>
    </thead>
    <tbody>
        <c:forEach var="u" items="${usuarios}">
            <tr>
                <td>${u.id}</td>
                <td>${u.nombre}</td>
                <td>${u.email}</td>
                <td>${u.telefono}</td>
                <td>${u.documento}</td>
                <td>${u.rolNombre}</td>
                <td>
                    <a class="btn btn-sm btn-primary" href="admin?accion=editarUsuario&id=${u.id}">Editar</a>
                    <form style="display:inline" action="admin" method="post">
                        <input type="hidden" name="accion" value="eliminarUsuario"/>
                        <input type="hidden" name="idUsuario" value="${u.id}"/>
                        <button class="btn btn-sm btn-danger" onclick="return confirm('Eliminar usuario?')">Eliminar</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<%@ include file="/lib/footer.jsp" %>
