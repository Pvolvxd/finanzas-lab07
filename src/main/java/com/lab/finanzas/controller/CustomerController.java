package com.lab.finanzas.controller;

import com.lab.finanzas.dto.CustomerRequest;
import com.lab.finanzas.service.CustomerService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/customers")
public class CustomerController {

    private final CustomerService customerService;

    public CustomerController(CustomerService customerService) {
        this.customerService = customerService;
    }

    @GetMapping
    public String listar(Model model) {
        model.addAttribute("customers", customerService.listarTodos());
        return "customers/list";
    }

    @GetMapping("/nuevo")
    public String formulario(Model model) {
        model.addAttribute("customer", new CustomerRequest());
        return "customers/form";
    }

    @PostMapping("/guardar")
    public String guardar(@ModelAttribute CustomerRequest request) {
        customerService.guardar(request);
        return "redirect:/customers";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Long id) {
        customerService.eliminar(id);
        return "redirect:/customers";
    }
}