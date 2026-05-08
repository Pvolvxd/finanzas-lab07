package com.lab.finanzas.service;

import com.lab.finanzas.model.Entrada;
import com.lab.finanzas.repository.EntradaRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class EntradaService {

    private final EntradaRepository entradaRepository;

    public EntradaService(EntradaRepository entradaRepository) {
        this.entradaRepository = entradaRepository;
    }

    public List<Entrada> listarTodos() {
        return entradaRepository.findAll();
    }

    public void guardar(Entrada entrada) {
        entradaRepository.save(entrada);
    }

    public Entrada buscarPorId(Long id) {
        return entradaRepository.findById(id).orElseThrow();
    }

    public void eliminar(Long id) {
        entradaRepository.deleteById(id);
    }

    public Double totalIngresos() {
        return entradaRepository.findAll()
                .stream()
                .mapToDouble(Entrada::getMonto)
                .sum();
    }
}