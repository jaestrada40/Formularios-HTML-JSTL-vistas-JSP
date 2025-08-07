package com.darwinruiz.edujspapp.repositories;

import com.darwinruiz.edujspapp.models.Profesor;

import java.util.ArrayList;
import java.util.List;

public class ProfesorRepositorio {
    private static final List<Profesor> profesores = new ArrayList<>();
    private static int secuenciaId = 1;

    // Método explícito para inicializar datos
    public ProfesorRepositorio() {
        if (profesores.isEmpty()) {
            inicializarDatos();
        }
    }

    private void inicializarDatos() {
        profesores.add(new Profesor(secuenciaId++, "Lic. Francisco Ruano", "fruano@catedratico.uspg.edu.gt", "Masculino", true, 
                "Física", List.of("Física I", "Física II"), "Profesora con 15 años de experiencia", "2020-01-15"));
        profesores.add(new Profesor(secuenciaId++, "Ing. Jonathan Sandoval", "jsandoval@catedratico.uspg.edu.gt", "Masculino", false, 
                "Informática", List.of("Programación", "Bases de Datos"), "Especialista en desarrollo web", "2021-03-20"));
        profesores.add(new Profesor(secuenciaId++, "Lic. Darwin Ruiz", "darwinruiz@catedratico.uspg.edu.gt", "Masculino", true, 
                "Matemática", List.of("Álgebra", "Cálculo"), "Matemático", "2019-08-10"));
    }

    public List<Profesor> listar() {
        return profesores;
    }

    public void agregar(Profesor profesor) {
        profesor.setId(secuenciaId++);
        profesores.add(profesor);
    }

    public Profesor buscarPorId(int id) {
        for (Profesor p : profesores) {
            if (p.getId() == id) return p;
        }
        return null;
    }

    public void actualizar(Profesor profesor) {
        Profesor existente = buscarPorId(profesor.getId());
        if (existente != null) {
            existente.setNombre(profesor.getNombre());
            existente.setEmail(profesor.getEmail());
            existente.setGenero(profesor.getGenero());
            existente.setTiempoCompleto(profesor.isTiempoCompleto());
            existente.setEspecialidad(profesor.getEspecialidad());
            existente.setCursosAsignados(profesor.getCursosAsignados());
            existente.setObservaciones(profesor.getObservaciones());
            existente.setFechaIngreso(profesor.getFechaIngreso());
        }
    }

    public void eliminar(int id) {
        profesores.removeIf(p -> p.getId() == id);
    }
} 