package com.lab.finanzas.controller;

import com.lab.finanzas.model.Salida;
import com.lab.finanzas.service.SalidaService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/salidas")
public class SalidaController {

    private final SalidaService salidaService;

    public SalidaController(SalidaService salidaService) {
        this.salidaService = salidaService;
    }

    @GetMapping
    public String listar(Model model) {
        model.addAttribute("salidas", salidaService.listarTodos());
        return "salidas/list";
    }

    @GetMapping("/nuevo")
    public String formulario(Model model) {
        model.addAttribute("salida", new Salida());
        return "salidas/form";
    }

    @PostMapping("/guardar")
    public String guardar(@ModelAttribute Salida salida) {
        salidaService.guardar(salida);
        return "redirect:/salidas";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Long id) {
        salidaService.eliminar(id);
        return "redirect:/salidas";
    }
}
