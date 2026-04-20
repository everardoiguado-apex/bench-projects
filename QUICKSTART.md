# Quick Start Guide - CopilotDemo

## ⚡ 30-Second Setup

### 1. Build the Project
```bash
cd /Users/everardoiguado/Documents/Git/Bench/CopilotDemo
mvn clean install -DskipTests
```

### 2. Run Tests (All Pass ✅)
```bash
mvn test
# Expected: 17 tests pass, 0 failures
```

### 3. Start the Application
```bash
mvn spring-boot:run
```

### 4. Test an Endpoint
```bash
curl http://localhost:8080/api/products | jq .
```

---

## 📋 What You Get

### 5 Sample Products Pre-loaded
- Laptop ($1299.99)
- Wireless Mouse ($29.99)
- Mechanical Keyboard ($149.99)
- 4K Monitor ($499.99)
- Wireless Headphones ($199.99)

### REST API Endpoints
```
GET     /api/products              Get all products
GET     /api/products/{id}         Get product by ID
POST    /api/products              Create new product
PUT     /api/products/{id}         Update product
DELETE  /api/products/{id}         Delete product
```

### Comprehensive Tests (17 Total)
- 9 Integration Tests (endpoints)
- 8 Unit Tests (business logic)

---

## 🧪 Quick Test Examples

### Get All Products
```bash
curl http://localhost:8080/api/products
```

### Create Product
```bash
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Item",
    "description": "Test Description",
    "price": 99.99,
    "quantity": 5
  }'
```

### Update Product
```bash
curl -X PUT http://localhost:8080/api/products/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Updated Item",
    "description": "Updated Description",
    "price": 149.99,
    "quantity": 10
  }'
```

### Delete Product
```bash
curl -X DELETE http://localhost:8080/api/products/1
```

---

## 📂 Project Structure

```
src/main/java/org/example/
├── Main.java                  # Spring Boot entry point
├── model/
│   └── Product.java          # JPA Entity
├── repository/
│   └── ProductRepository.java # Data access layer
├── service/
│   └── ProductService.java   # Business logic
├── controller/
│   └── ProductController.java # REST endpoints
└── config/
    └── DataInitializer.java  # Sample data loader

src/test/java/org/example/
├── controller/
│   └── ProductControllerTest.java # 9 integration tests
└── service/
    └── ProductServiceTest.java    # 8 unit tests
```

---

## 🔧 Technology Stack

- **Java**: 11+
- **Spring Boot**: 2.7.18
- **Spring Data JPA**: Database ORM
- **H2 Database**: In-memory testing database
- **Maven**: Build tool
- **JUnit 5**: Test framework
- **Mockito**: Mocking framework
- **MockMvc**: REST testing

---

## 📊 Test Coverage

```
Total Tests: 17
├── Controller Tests: 9 ✅
│   ├── POST /api/products (Create)
│   ├── GET /api/products (Get All)
│   ├── GET /api/products/{id} (Get by ID)
│   ├── PUT /api/products/{id} (Update)
│   ├── DELETE /api/products/{id} (Delete)
│   └── Error handling (404, etc)
│
└── Service Tests: 8 ✅
    ├── CRUD operations
    ├── Error cases
    └── Mocked repository layer
```

---

## 🎯 Standard RESTful API Structure

The project implements the standard 3-layer architecture:

### 1. **Controller Layer** (REST Endpoints)
- Handles HTTP requests/responses
- Maps HTTP methods to service calls
- Returns proper HTTP status codes

### 2. **Service Layer** (Business Logic)
- Implements business rules
- Orchestrates data operations
- No direct HTTP knowledge

### 3. **Repository Layer** (Data Access)
- Manages database operations
- Uses Spring Data JPA
- Provides CRUD methods

### 4. **Model Layer** (Domain Objects)
- JPA Entities
- Database schema mapping

---

## ✨ Features Demonstrated

✓ **CRUD Operations**: Create, Read, Update, Delete
✓ **Service Layer**: Business logic separation
✓ **Repository Pattern**: Data access abstraction
✓ **REST Principles**: Proper HTTP methods and status codes
✓ **Error Handling**: 404 for not found, 204 for delete, etc.
✓ **Testing**: Integration and unit tests with Mockito
✓ **Sample Data**: Automatic initialization on startup
✓ **In-Memory Database**: H2 for quick testing
✓ **JSON API**: Full JSON request/response support

---

## 🚀 Next Commands

### View Logs
```bash
mvn spring-boot:run | grep -E "(ERROR|INFO|WARN)"
```

### Run Specific Test
```bash
mvn test -Dtest=ProductControllerTest
mvn test -Dtest=ProductServiceTest
```

### Check H2 Console
```
http://localhost:8080/h2-console
```

### Clean Build
```bash
mvn clean
```

### Full Rebuild
```bash
mvn clean install
```

---

## 📚 Documentation

- **README.md**: Comprehensive documentation
- **TESTING_GUIDE.md**: Detailed testing information
- **Javadoc**: Available in source files

---

## 💡 Pro Tips

1. **Keep app running in one terminal**, use another for testing
2. **Use `jq`** for pretty JSON output: `curl ... | jq .`
3. **Use H2 Console** to inspect database: `http://localhost:8080/h2-console`
4. **Postman** works great for API testing if you prefer GUI
5. **Sample data resets** when you restart the app (in-memory DB)

---

## ❓ Common Issues

| Problem | Solution |
|---------|----------|
| Port 8080 in use | `lsof -i :8080` then `kill -9 <PID>` |
| Tests fail | Run `mvn clean install` first |
| Java version error | Ensure Java 11+: `java -version` |
| No sample data | App must be running - data loads on startup |

---

## 🎓 Learning Path

1. **Start**: Run the app and test endpoints with cURL
2. **Explore**: Check sample data in H2 console
3. **Study**: Review the code layers (Controller → Service → Repository)
4. **Modify**: Add new fields or endpoints
5. **Test**: Write tests for your changes

**Happy Testing!** 🎉

