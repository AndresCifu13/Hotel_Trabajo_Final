<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/lib/header.jsp" %>
<h3>Iniciar sesión</h3>
<form action="auth" method="post">
    <input type="hidden" name="accion" value="login">

    <div class="mb-3">
        <label>Email</label>
        <input type="email" class="form-control" name="email" required>
    </div>

    <div class="mb-3">
        <label>Contraseña</label>
        <input type="password" class="form-control" name="password" required>
    </div>

    <button class="btn btn-primary w-100">Ingresar</button>

    <c:if test="${not empty error}">
        <div class="alert alert-danger mt-3">${error}</div>
    </c:if>
</form>

<%@ include file="/lib/footer.jsp" %>
