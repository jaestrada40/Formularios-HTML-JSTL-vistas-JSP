package com.darwinruiz.edujspapp.repositories;

import com.darwinruiz.edujspapp.models.Carrera;

import java.util.ArrayList;
import java.util.List;

public class CarreraRepositorio {
    private static final List<Carrera> carreras = new ArrayList<>();
    private static int secuenciaId = 1;

    // Método explícito para inicializar datos
    public CarreraRepositorio() {
        if (carreras.isEmpty()) {
            inicializarDatos();
        }
    }

    private void inicializarDatos() {
        carreras.add(new Carrera(secuenciaId++, "Ingeniería en Sistemas y Ciencias de la Computación", "SIS01", 
                "Ingeniería", "Licenciatura", List.of("Presencial", "Virtual"), true, 
                "Carrera que forma profesionales en desarrollo de software y tecnologías de la información"));
        carreras.add(new Carrera(secuenciaId++, "Ingeniería Civil", "CIV02", 
                "Ingeniería", "Licenciatura", List.of("Presencial"), true, 
                "Carrera enfocada en construcción y diseño de infraestructura"));
        carreras.add(new Carrera(secuenciaId++, "Medicina", "MED01", 
                "Medicina", "Licenciatura", List.of("Presencial"), true, 
                "Carrera de medicina general con enfoque en atención primaria"));
        carreras.add(new Carrera(secuenciaId++, "Arquitectura", "ARQ01", 
                "Arquitectura", "Licenciatura", List.of("Presencial", "Semipresencial"), false, 
                "Carrera suspendida temporalmente por reestructuración"));
    }

    public List<Carrera> listar() {
        return carreras;
    }

    public void agregar(Carrera carrera) {
        carrera.setId(secuenciaId++);
        carreras.add(carrera);
    }

    public Carrera buscarPorId(int id) {
        for (Carrera c : carreras) {
            if (c.getId() == id) return c;
        }
        return null;
    }

    public void actualizar(Carrera carrera) {
        Carrera existente = buscarPorId(carrera.getId());
        if (existente != null) {
            existente.setNombre(carrera.getNombre());
            existente.setCodigo(carrera.getCodigo());
            existente.setFacultad(carrera.getFacultad());
            existente.setNivel(carrera.getNivel());
            existente.setModalidades(carrera.getModalidades());
            existente.setEstadoActiva(carrera.isEstadoActiva());
            existente.setDescripcion(carrera.getDescripcion());
        }
    }

    public void eliminar(int id) {
        carreras.removeIf(c -> c.getId() == id);
    }
} 