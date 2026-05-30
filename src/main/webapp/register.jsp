<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/lib/header.jsp" %>
<h3>Registro</h3>
<form action="auth" method="post">
    <input type="hidden" name="accion" value="register">
    <div class="mb-3">
        <label>Nombre:</label>
        <input type="text" name="nombre" class="form-control" required>
    </div>
    <div class="mb-3">
        <label>Email:</label>
        <input type="email" name="email" class="form-control" required>
    </div>
    <div class="mb-3">
        <label>Contraseña:</label>
        <input type="password" name="password" class="form-control" required>
    </div>
    <div class="mb-3">
        <label>Teléfono:</label>
        <input type="text" name="telefono" class="form-control">
    </div>
    <div class="mb-3">
        <label>Documento:</label>
        <input type="text" name="documento" class="form-control">
    </div>
    <button class="btn btn-primary">Registrarme</button>
</form>

<%@ include file="/lib/footer.jsp" %>
