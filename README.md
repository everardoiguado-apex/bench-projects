# CopilotDemo - RESTful API Application

A complete Spring Boot RESTful API application with CRUD operations, services, repositories, and comprehensive tests.

## Project Structure

```
CopilotDemo/
├── src/
│   ├── main/
│   │   ├── java/org/example/
│   │   │   ├── Main.java                 # Spring Boot entry point
│   │   │   ├── model/
│   │   │   │   └── Product.java          # JPA Entity
│   │   │   ├── repository/
│   │   │   │   └── ProductRepository.java # Data access layer
│   │   │   ├── service/
│   │   │   │   └── ProductService.java   # Business logic layer
│   │   │   ├── controller/
│   │   │   │   └── ProductController.java # REST endpoints
│   │   │   └── config/
│   │   │       └── DataInitializer.java  # Sample data loader
│   │   └── resources/
│   │       └── application.properties    # Configuration
│   └── test/
│       ├── java/org/example/
│       │   ├── controller/
│       │   │   └── ProductControllerTest.java # Integration tests
│       │   └── service/
│       │       └── ProductServiceTest.java   # Unit tests
```

## Features

✓ **Model Layer**: JPA Entity with Hibernate annotations
✓ **Repository Layer**: Spring Data JPA for database operations
✓ **Service Layer**: Business logic with CRUD operations
✓ **Controller Layer**: RESTful endpoints with proper HTTP status codes
✓ **Data Initialization**: Automatic sample data loading on startup
✓ **Comprehensive Tests**: Integration tests + Unit tests with Mockito
✓ **H2 Database**: In-memory database for quick testing
✓ **Error Handling**: Proper HTTP response status codes (201, 204, 404, etc.)

## REST API Endpoints

```
GET     /api/products           - Get all products
GET     /api/products/{id}      - Get product by ID
POST    /api/products           - Create new product
PUT     /api/products/{id}      - Update product
DELETE  /api/products/{id}      - Delete product
```

## Getting Started

### Prerequisites
- Java 24 or higher
- Maven 3.6+

### Installation

1. Navigate to project directory:
```bash
cd /Users/everardoiguado/Documents/Git/Bench/CopilotDemo
```

2. Build the project:
```bash
mvn clean install
```

3. Run the application:
```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080` and automatically:
- Create the database schema
- Load 5 sample products (Laptop, Mouse, Keyboard, Monitor, Headphones)
- Display API endpoints information

## Testing

### Run All Tests
```bash
mvn test
```

### Run Specific Test Suite
```bash
# Integration tests for Controller
mvn test -Dtest=ProductControllerTest

# Unit tests for Service
mvn test -Dtest=ProductServiceTest
```

### Test Coverage
- **ProductControllerTest** (9 tests):
  - Create product
  - Get all products
  - Get product by ID
  - Get product not found
  - Update product
  - Update product not found
  - Delete product
  - Delete product not found
  - Get empty product list

- **ProductServiceTest** (8 tests):
  - Get all products
  - Get product by ID
  - Get product by ID not found
  - Create product
  - Update product
  - Update product not found
  - Delete product
  - Delete product not found

## Example API Requests

### Using cURL

**Get all products:**
```bash
curl -X GET http://localhost:8080/api/products
```

**Get product by ID:**
```bash
curl -X GET http://localhost:8080/api/products/1
```

**Create new product:**
```bash
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "New Product",
    "description": "Product description",
    "price": 99.99,
    "quantity": 5
  }'
```

**Update product:**
```bash
curl -X PUT http://localhost:8080/api/products/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Updated Product",
    "description": "Updated description",
    "price": 149.99,
    "quantity": 10
  }'
```

**Delete product:**
```bash
curl -X DELETE http://localhost:8080/api/products/1
```

### Using Postman

1. Import the API endpoints in Postman
2. Set request method (GET, POST, PUT, DELETE)
3. Set request URL (e.g., `http://localhost:8080/api/products`)
4. For POST/PUT requests, set header: `Content-Type: application/json`
5. Add JSON body for POST/PUT requests
6. Click Send

## Sample Data

On startup, the application loads 5 sample products:

```
1. Laptop - $1299.99 (15 units)
2. Wireless Mouse - $29.99 (50 units)
3. Mechanical Keyboard - $149.99 (25 units)
4. 4K Monitor - $499.99 (10 units)
5. Wireless Headphones - $199.99 (30 units)
```

## Database

- **Type**: H2 (In-memory)
- **URL**: `jdbc:h2:mem:testdb`
- **Console**: Available at `http://localhost:8080/h2-console`
- **Username**: `sa`
- **Password**: (empty)
- **DDL**: Auto-generated on startup

## Technology Stack

- **Framework**: Spring Boot 3.2.0
- **ORM**: Hibernate/JPA
- **Database**: H2
- **Testing**: JUnit 5, Mockito, Spring Boot Test
- **Build Tool**: Maven
- **Java**: 24

## Configuration

Edit `src/main/resources/application.properties` to modify:
- Server port
- Database URL and credentials
- Hibernate/JPA settings
- H2 Console configuration

## Project Setup Used

This project demonstrates:
- ✓ Layered architecture (Model → Repository → Service → Controller)
- ✓ Dependency Injection with Spring annotations
- ✓ RESTful API design principles
- ✓ CRUD operations
- ✓ Exception handling
- ✓ Integration testing with MockMvc
- ✓ Unit testing with Mockito
- ✓ Data initialization with CommandLineRunner
- ✓ CORS support for cross-origin requests

## Next Steps

To extend this application:
1. Add validation with `@Valid` and validation annotations
2. Implement custom exceptions and global exception handler
3. Add logging with SLF4J
4. Implement pagination and sorting
5. Add authentication and authorization (Spring Security)
6. Switch to PostgreSQL or MySQL for production
7. Add API documentation with Swagger/SpringFox
8. Implement caching with Redis
9. Add message queue support (RabbitMQ/Kafka)
10. Deploy with Docker

## License

This is a demonstration project.

