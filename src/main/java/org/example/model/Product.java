package org.example.model;

import javax.persistence.*;
import io.swagger.v3.oas.annotations.media.Schema;

@Entity
@Table(name = "products")
@Schema(description = "Product entity representing an item in the catalog")
public class Product {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Schema(description = "Unique identifier for the product", example = "1")
    private Long id;
    
    @Column(nullable = false)
    @Schema(description = "Product name", example = "Laptop", required = true)
    private String name;
    
    @Column(length = 1000)
    @Schema(description = "Detailed product description", example = "High-performance laptop with 16GB RAM")
    private String description;
    
    @Column(nullable = false)
    @Schema(description = "Product price in USD", example = "1299.99", required = true)
    private Double price;
    
    @Column(nullable = false)
    @Schema(description = "Available quantity in stock", example = "15", required = true)
    private Integer quantity;
    
    public Product() {
    }
    
    public Product(String name, String description, Double price, Integer quantity) {
        this.name = name;
        this.description = description;
        this.price = price;
        this.quantity = quantity;
    }
    
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public Double getPrice() {
        return price;
    }
    
    public void setPrice(Double price) {
        this.price = price;
    }
    
    public Integer getQuantity() {
        return quantity;
    }
    
    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }
}

