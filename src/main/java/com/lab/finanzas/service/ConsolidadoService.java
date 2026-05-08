package com.lab.finanzas.service;

import com.lab.finanzas.model.Consolidado;
import org.springframework.stereotype.Service;

@Service
public class ConsolidadoService {

    private final EntradaService entradaService;
    private final SalidaService salidaService;

    public ConsolidadoService(EntradaService entradaService, SalidaService salidaService) {
        this.entradaService = entradaService;
        this.salidaService = salidaService;
    }

    public Consolidado calcular() {
        Double ingresos = entradaService.totalIngresos();
        Double gastos = salidaService.totalGastos();
        Consolidado consolidado = new Consolidado();
        consolidado.setTotalIngresos(ingresos);
        consolidado.setTotalGastos(gastos);
        consolidado.setCajaNeta(ingresos - gastos);
        return consolidado;
    }
}