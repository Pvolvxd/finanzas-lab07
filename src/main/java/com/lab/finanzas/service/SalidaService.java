package com.lab.finanzas.service;

import com.lab.finanzas.model.Salida;
import com.lab.finanzas.repository.SalidaRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class SalidaService {

    private final SalidaRepository salidaRepository;

    public SalidaService(SalidaRepository salidaRepository) {
        this.salidaRepository = salidaRepository;
    }

    public List<Salida> listarTodos() {
        return salidaRepository.findAll();
    }

    public void guardar(Salida salida) {
        salidaRepository.save(salida);
    }

    public Salida buscarPorId(Long id) {
        return salidaRepository.findById(id).orElseThrow();
    }

    public void eliminar(Long id) {
        salidaRepository.deleteById(id);
    }

    public Double totalGastos() {
        return salidaRepository.findAll()
                .stream()
                .mapToDouble(Salida::getMonto)
                .sum();
    }
}