package com.darwinruiz.edujspapp.services;

import com.darwinruiz.edujspapp.models.Carrera;
import com.darwinruiz.edujspapp.repositories.CarreraRepositorio;

import java.util.List;

public class CarreraService {
    private final CarreraRepositorio repositorio = new CarreraRepositorio();

    public List<Carrera> obtenerTodas() {
        return repositorio.listar();
    }

    public void registrar(Carrera carrera) {
        repositorio.agregar(carrera);
    }

    public Carrera buscarPorId(int id) {
        return repositorio.buscarPorId(id);
    }

    public void actualizar(Carrera carrera) {
        repositorio.actualizar(carrera);
    }

    public void eliminar(int id) {
        repositorio.eliminar(id);
    }
} 