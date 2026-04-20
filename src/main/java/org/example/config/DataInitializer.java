package org.example.config;

import org.example.model.Product;
import org.example.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    private final ProductRepository productRepository;

    public DataInitializer(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        System.out.println("========================================");
        System.out.println("Initializing sample data...");
        System.out.println("========================================");

        // Create sample products
        Product laptop = new Product(
                "Laptop",
                "High-performance laptop with 16GB RAM and 512GB SSD",
                1299.99,
                15
        );

        Product mouse = new Product(
                "Wireless Mouse",
                "Ergonomic wireless mouse with long battery life",
                29.99,
                50
        );

        Product keyboard = new Product(
                "Mechanical Keyboard",
                "RGB mechanical keyboard with Cherry MX switches",
                149.99,
                25
        );

        Product monitor = new Product(
                "4K Monitor",
                "27-inch 4K UHD monitor with 144Hz refresh rate",
                499.99,
                10
        );

        Product headphones = new Product(
                "Wireless Headphones",
                "Noise-cancelling wireless headphones with 30-hour battery",
                199.99,
                30
        );

        // Save to database
        productRepository.save(laptop);
        productRepository.save(mouse);
        productRepository.save(keyboard);
        productRepository.save(monitor);
        productRepository.save(headphones);

        System.out.println("✓ 5 sample products created successfully!");
        System.out.println("\n========================================");
        System.out.println("API Endpoints Available:");
        System.out.println("========================================");
        System.out.println("GET     http://localhost:8080/api/products");
        System.out.println("GET     http://localhost:8080/api/products/{id}");
        System.out.println("POST    http://localhost:8080/api/products");
        System.out.println("PUT     http://localhost:8080/api/products/{id}");
        System.out.println("DELETE  http://localhost:8080/api/products/{id}");
        System.out.println("\nH2 Console: http://localhost:8080/h2-console");
        System.out.println("========================================\n");
    }
}
