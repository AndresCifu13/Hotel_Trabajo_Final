<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>HotelTrabajoFinal</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
    </head>
    <body class="bg-white">
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
            <div class="container">
                <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">Hotel Altamar</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="menu">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/habitaciones.jsp">Habitaciones</a></li>
                            <c:if test="${not empty sessionScope.usuario}">
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/perfil.jsp">Perfil</a></li>
                            </c:if>
                            <c:if test="${not empty sessionScope.usuario and sessionScope.usuario.idRol == 1}">
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/admin?accion=panel">Admin</a></li>
                            </c:if>
                            <c:choose>
                                <c:when test="${not empty sessionScope.usuario}">
                                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth?accion=logout">Salir</a></li>
                                </c:when>
                                <c:otherwise>
                                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/login.jsp">Ingresar</a></li>
                                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/register.jsp">Registrarse</a></li>
                                </c:otherwise>
                            </c:choose>

                    </ul>
                </div>
            </div>
        </nav>
        <div class="container">
            <c:if test="${not empty param.msg}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    ${param.msg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
