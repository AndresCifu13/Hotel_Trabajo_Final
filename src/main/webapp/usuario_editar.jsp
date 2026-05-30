<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/lib/header.jsp" %>
<c:if test="${not empty param.msg}">
    <div class="container mt-3">
        <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
            ${param.msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </div>
</c:if>


<div class="container mt-5">
    <h3 class="text-primary mb-4 text-center">Editar Usuario</h3>

    <form action="usuario" method="post" class="card p-4 shadow-sm">
        <input type="hidden" name="accion" value="actualizar">
        <input type="hidden" name="id" value="${usuarioEditar.id}">

        <div class="mb-3">
            <label class="form-label">Nombre:</label>
            <input type="text" class="form-control" name="nombre" value="${usuarioEditar.nombre}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email:</label>
            <input type="email" class="form-control" name="email" value="${usuarioEditar.email}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Teléfono:</label>
            <input type="text" class="form-control" name="telefono" value="${usuarioEditar.telefono}">
        </div>

        <div class="mb-3">
            <label class="form-label">Documento:</label>
            <input type="text" class="form-control" name="documento" value="${usuarioEditar.documento}">
        </div>

        <div class="mb-3">
            <label class="form-label">Rol:</label>
            <select name="idRol" class="form-select">
                <option value="1" ${usuarioEditar.idRol == 1 ? 'selected' : ''}>Administrador</option>
                <option value="2" ${usuarioEditar.idRol == 2 ? 'selected' : ''}>Cliente</option>
            </select>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-success">Guardar cambios</button>
            <a href="admin?accion=panel" class="btn btn-secondary">Cancelar</a>
        </div>
    </form>
</div>

<%@ include file="/lib/footer.jsp" %>
