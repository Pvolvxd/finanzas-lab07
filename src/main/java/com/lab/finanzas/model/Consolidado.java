package com.lab.finanzas.model;

import jakarta.persistence.*;

@Entity
@Table(name = "consolidados")
public class Consolidado {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private Double totalIngresos;
    private Double totalGastos;
    private Double cajaNeta;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Double getTotalIngresos() { return totalIngresos; }
    public void setTotalIngresos(Double totalIngresos) { this.totalIngresos = totalIngresos; }

    public Double getTotalGastos() { return totalGastos; }
    public void setTotalGastos(Double totalGastos) { this.totalGastos = totalGastos; }

    public Double getCajaNeta() { return cajaNeta; }
    public void setCajaNeta(Double cajaNeta) { this.cajaNeta = cajaNeta; }
}