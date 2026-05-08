package com.lab.finanzas.controller;

import com.lab.finanzas.model.Entrada;
import com.lab.finanzas.service.CustomerService;
import com.lab.finanzas.service.EntradaService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/entradas")
public class EntradaController {

    private final EntradaService entradaService;
    private final CustomerService customerService;

    public EntradaController(EntradaService entradaService, CustomerService customerService) {
        this.entradaService = entradaService;
        this.customerService = customerService;
    }

    @GetMapping
    public String listar(Model model) {
        model.addAttribute("entradas", entradaService.listarTodos());
        return "entradas/list";
    }

    @GetMapping("/nuevo")
    public String formulario(Model model) {
        model.addAttribute("entrada", new Entrada());
        model.addAttribute("customers", customerService.listarTodos());
        model.addAttribute("categorias", Entrada.Categoria.values());
        model.addAttribute("estados", Entrada.Estado.values());
        return "entradas/form";
    }

    @PostMapping("/guardar")
    public String guardar(@ModelAttribute Entrada entrada) {
        entradaService.guardar(entrada);
        return "redirect:/entradas";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Long id) {
        entradaService.eliminar(id);
        return "redirect:/entradas";
    }
}