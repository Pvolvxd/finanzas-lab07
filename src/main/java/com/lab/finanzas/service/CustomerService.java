package com.lab.finanzas.service;

import com.lab.finanzas.dto.CustomerRequest;
import com.lab.finanzas.model.Customer;
import com.lab.finanzas.repository.CustomerRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class CustomerService {

    private final CustomerRepository customerRepository;

    public CustomerService(CustomerRepository customerRepository) {
        this.customerRepository = customerRepository;
    }

    public List<Customer> listarTodos() {
        return customerRepository.findAll();
    }

    public void guardar(CustomerRequest request) {
        Customer customer = new Customer();
        customer.setNombre(request.getNombre());
        customer.setEmail(request.getEmail());
        customer.setTelefono(request.getTelefono());
        customerRepository.save(customer);
    }

    public Customer buscarPorId(Long id) {
        return customerRepository.findById(id).orElseThrow();
    }

    public void eliminar(Long id) {
        customerRepository.deleteById(id);
    }
}