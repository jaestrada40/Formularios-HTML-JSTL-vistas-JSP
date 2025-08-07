

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Formulario de Carrera</h2>

<form method="post" action="carrera" class="row g-3">
  <input type="hidden" name="accion" value="guardar" />
  <c:if test="${carrera != null}">
    <input type="hidden" name="id" value="${carrera.id}" />
  </c:if>

  <div class="col-md-6">
    <label>Nombre de la Carrera:</label>
    <input type="text" name="nombre" class="form-control" required
           value="${carrera != null ? carrera.nombre : ''}" 
           placeholder="Ej. Ingeniería en Sistemas" />
  </div>

  <div class="col-md-6">
    <label>Código Interno:</label>
    <input type="text" name="codigo" class="form-control" required
           value="${carrera != null ? carrera.codigo : ''}" 
           placeholder="Ej. SIS01, ARQ02" />
  </div>

  <div class="col-md-6">
    <label>Facultad:</label>
    <select name="facultad" class="form-select" required>
      <option value="">Seleccione una facultad</option>
      <option value="Ingeniería" <c:if test="${carrera.facultad == 'Ingeniería'}">selected</c:if>>Ingeniería</option>
      <option value="Medicina" <c:if test="${carrera.facultad == 'Medicina'}">selected</c:if>>Medicina</option>
      <option value="Derecho" <c:if test="${carrera.facultad == 'Derecho'}">selected</c:if>>Derecho</option>
      <option value="Economía" <c:if test="${carrera.facultad == 'Economía'}">selected</c:if>>Economía</option>
      <option value="Arquitectura" <c:if test="${carrera.facultad == 'Arquitectura'}">selected</c:if>>Arquitectura</option>
      <option value="Humanidades" <c:if test="${carrera.facultad == 'Humanidades'}">selected</c:if>>Humanidades</option>
    </select>
  </div>

  <div class="col-md-6">
    <label>Nivel Académico:</label>
    <select name="nivel" class="form-select" required>
      <option value="">Seleccione un nivel</option>
      <option value="Técnico" <c:if test="${carrera.nivel == 'Técnico'}">selected</c:if>>Técnico</option>
      <option value="Licenciatura" <c:if test="${carrera.nivel == 'Licenciatura'}">selected</c:if>>Licenciatura</option>
      <option value="Maestría" <c:if test="${carrera.nivel == 'Maestría'}">selected</c:if>>Maestría</option>
      <option value="Doctorado" <c:if test="${carrera.nivel == 'Doctorado'}">selected</c:if>>Doctorado</option>
    </select>
  </div>

  <div class="col-md-6">
    <label>Modalidades Ofrecidas:</label>
    <select name="modalidades" class="form-select" multiple size="4">
      <c:set var="presencialSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Presencial'}">
            <c:set var="presencialSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Presencial" <c:if test="${presencialSelected}">selected</c:if>>Presencial</option>
      
      <c:set var="virtualSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Virtual'}">
            <c:set var="virtualSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Virtual" <c:if test="${virtualSelected}">selected</c:if>>Virtual</option>
      
      <c:set var="semipresencialSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Semipresencial'}">
            <c:set var="semipresencialSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Semipresencial" <c:if test="${semipresencialSelected}">selected</c:if>>Semipresencial</option>
      
      <c:set var="hibridaSelected" value="false" />
      <c:if test="${not empty carrera.modalidades}">
        <c:forEach var="modalidadItem" items="${carrera.modalidades}">
          <c:if test="${modalidadItem == 'Híbrida'}">
            <c:set var="hibridaSelected" value="true" />
          </c:if>
        </c:forEach>
      </c:if>
      <option value="Híbrida" <c:if test="${hibridaSelected}">selected</c:if>>Híbrida</option>
    </select>
    <small class="form-text text-muted">Mantenga presionado Ctrl (Cmd en Mac) para seleccionar múltiples opciones</small>
  </div>

  <div class="col-md-6">
    <label>Estado de la Carrera:</label><br />
    <div class="form-check">
      <input type="checkbox" name="estadoActiva" class="form-check-input" id="estadoActiva"
             <c:if test="${carrera.estadoActiva}">checked</c:if> />
      <label class="form-check-label" for="estadoActiva">
        Carrera Activa
      </label>
    </div>
  </div>

  <div class="col-12">
    <label>Descripción General:</label>
    <textarea name="descripcion" class="form-control" rows="4"
              placeholder="Descripción general de la carrera, objetivos, perfil del egresado, etc.">${carrera != null ? carrera.descripcion : ''}</textarea>
  </div>

  <div class="col-12">
    <button type="submit" class="btn btn-success">Guardar Carrera</button>
    <a href="carrera?accion=listar" class="btn btn-secondary">Cancelar</a>
  </div>
</form>