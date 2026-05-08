package com.lab.finanzas.controller;

import com.lab.finanzas.service.ConsolidadoService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ConsolidadoController {

    private final ConsolidadoService consolidadoService;

    public ConsolidadoController(ConsolidadoService consolidadoService) {
        this.consolidadoService = consolidadoService;
    }

    @GetMapping("/consolidado")
    public String ver(Model model) {
        model.addAttribute("consolidado", consolidadoService.calcular());
        return "consolidado/view";
    }
}