<%@ page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Listado de Carreras</h2>

<div class="mb-3">
    <a href="carrera?accion=nuevo" class="btn btn-primary">Nueva Carrera</a>
</div>

<table class="table table-striped table-bordered">
    <thead class="table-dark">
    <tr>
        <th>#</th>
        <th>Nombre</th>
        <th>Código</th>
        <th>Facultad</th>
        <th>Nivel</th>
        <th>Modalidades</th>
        <th>Estado</th>
        <th>Descripción</th>
        <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="c" items="${carreras}">
        <tr>
            <td>${c.id}</td>
            <td>${c.nombre}</td>
            <td><strong>${c.codigo}</strong></td>
            <td>${c.facultad}</td>
            <td>${c.nivel}</td>
            <td>
                <ul class="mb-0">
                    <c:forEach var="modalidad" items="${c.modalidades}">
                        <li>${modalidad}</li>
                    </c:forEach>
                </ul>
            </td>
            <td>
                <c:choose>
                    <c:when test="${c.estadoActiva}">
                        <span class="badge bg-success">Activa</span>
                    </c:when>
                    <c:otherwise>
                        <span class="badge bg-danger">Suspendida</span>
                    </c:otherwise>
                </c:choose>
            </td>
            <td>
                <c:choose>
                    <c:when test="${not empty c.descripcion and c.descripcion.length() > 50}">
                        ${c.descripcion.substring(0, 50)}...
                    </c:when>
                    <c:otherwise>
                        ${c.descripcion}
                    </c:otherwise>
                </c:choose>
            </td>
            <td>
                <a href="carrera?accion=editar&id=${c.id}" class="btn btn-sm btn-primary">Editar</a>
                <a href="carrera?accion=eliminar&id=${c.id}" class="btn btn-sm btn-danger"
                   onclick="return confirm('¿Eliminar esta carrera?');">Eliminar</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<c:if test="${empty carreras}">
    <div class="alert alert-info">
        No hay carreras registradas. <a href="carrera" class="alert-link">Registrar la primera carrera</a>
    </div>
</c:if> 