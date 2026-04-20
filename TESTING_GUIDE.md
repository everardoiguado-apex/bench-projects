# Testing Guide - CopilotDemo RESTful API

## Overview

The CopilotDemo project includes comprehensive automated tests and sample data initialization for easy testing and demonstration.

### Test Suite Summary

- **Total Tests**: 17
- **Test Status**: ✅ All Passing
- **Test Coverage**:
  - 9 Integration Tests (ProductControllerTest)
  - 8 Unit Tests (ProductServiceTest)

---

## Running Tests

### Run All Tests
```bash
cd /Users/everardoiguado/Documents/Git/Bench/CopilotDemo
mvn test
```

**Expected Output**:
```
[INFO] Tests run: 17, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
```

### Run Specific Test Class
```bash
# Run controller integration tests
mvn test -Dtest=ProductControllerTest

# Run service unit tests
mvn test -Dtest=ProductServiceTest
```

### Run Single Test Method
```bash
mvn test -Dtest=ProductControllerTest#testCreateProduct
```

---

## Test Details

### Integration Tests (ProductControllerTest)

Located: `src/test/java/org/example/controller/ProductControllerTest.java`

Uses Spring Boot Test context with MockMvc for testing REST endpoints.

**Tests Included**:

1. **testCreateProduct** ✓
   - Verifies product creation via POST endpoint
   - Validates HTTP 201 CREATED status
   - Checks response body contains correct data

2. **testGetAllProducts** ✓
   - Tests retrieval of all products
   - Verifies correct number of products returned
   - Validates product data in response

3. **testGetProductById** ✓
   - Tests retrieval of single product by ID
   - Validates HTTP 200 OK status
   - Verifies correct product returned

4. **testGetProductByIdNotFound** ✓
   - Tests 404 response when product doesn't exist
   - Validates error handling

5. **testUpdateProduct** ✓
   - Tests product update via PUT endpoint
   - Validates all fields updated correctly
   - Checks HTTP 200 OK status

6. **testUpdateProductNotFound** ✓
   - Tests 404 when trying to update non-existent product
   - Validates error handling

7. **testDeleteProduct** ✓
   - Tests deletion via DELETE endpoint
   - Validates HTTP 204 NO CONTENT status
   - Verifies product no longer exists after deletion

8. **testDeleteProductNotFound** ✓
   - Tests 404 when deleting non-existent product
   - Validates error handling

9. **testGetEmptyProductList** ✓
   - Tests GET with no products in database
   - Validates empty array response

### Unit Tests (ProductServiceTest)

Located: `src/test/java/org/example/service/ProductServiceTest.java`

Uses Mockito for mocking repository layer.

**Tests Included**:

1. **testGetAllProducts** ✓
   - Tests service retrieval method
   - Mocks repository.findAll()
   - Validates correct return value

2. **testGetProductById** ✓
   - Tests single product retrieval
   - Mocks repository.findById()
   - Validates Optional with product

3. **testGetProductByIdNotFound** ✓
   - Tests retrieval of non-existent product
   - Validates empty Optional returned

4. **testCreateProduct** ✓
   - Tests product creation logic
   - Mocks repository.save()
   - Validates saved product returned

5. **testUpdateProduct** ✓
   - Tests update logic
   - Mocks repository findById and save
   - Validates all fields updated

6. **testUpdateProductNotFound** ✓
   - Tests update of non-existent product
   - Validates null returned

7. **testDeleteProduct** ✓
   - Tests deletion logic
   - Mocks existsById and deleteById
   - Validates true returned on success

8. **testDeleteProductNotFound** ✓
   - Tests deletion of non-existent product
   - Validates false returned

---

## Manual Testing with cURL

### Start the Application
```bash
cd /Users/everardoiguado/Documents/Git/Bench/CopilotDemo
mvn spring-boot:run
```

The application will:
1. Start on `http://localhost:8080`
2. Initialize H2 in-memory database
3. Load 5 sample products
4. Display available endpoints

### Sample Data Loaded

On startup, these 5 products are automatically created:

```json
1. Laptop - $1299.99 (15 units)
2. Wireless Mouse - $29.99 (50 units)
3. Mechanical Keyboard - $149.99 (25 units)
4. 4K Monitor - $499.99 (10 units)
5. Wireless Headphones - $199.99 (30 units)
```

### API Testing Examples

#### 1. Get All Products
```bash
curl -X GET http://localhost:8080/api/products | jq .
```

**Response** (200 OK):
```json
[
  {
    "id": 1,
    "name": "Laptop",
    "description": "High-performance laptop with 16GB RAM and 512GB SSD",
    "price": 1299.99,
    "quantity": 15
  },
  ...
]
```

#### 2. Get Product by ID
```bash
curl -X GET http://localhost:8080/api/products/1 | jq .
```

**Response** (200 OK):
```json
{
  "id": 1,
  "name": "Laptop",
  "description": "High-performance laptop with 16GB RAM and 512GB SSD",
  "price": 1299.99,
  "quantity": 15
}
```

#### 3. Create New Product
```bash
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "USB-C Cable",
    "description": "High-speed USB-C cable",
    "price": 15.99,
    "quantity": 100
  }' | jq .
```

**Response** (201 CREATED):
```json
{
  "id": 6,
  "name": "USB-C Cable",
  "description": "High-speed USB-C cable",
  "price": 15.99,
  "quantity": 100
}
```

#### 4. Update Product
```bash
curl -X PUT http://localhost:8080/api/products/6 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Premium USB-C Cable",
    "description": "Premium high-speed USB-C cable with warranty",
    "price": 25.99,
    "quantity": 50
  }' | jq .
```

**Response** (200 OK):
```json
{
  "id": 6,
  "name": "Premium USB-C Cable",
  "description": "Premium high-speed USB-C cable with warranty",
  "price": 25.99,
  "quantity": 50
}
```

#### 5. Delete Product
```bash
curl -X DELETE http://localhost:8080/api/products/6 -v
```

**Response** (204 NO CONTENT - no body, just status code)

#### 6. Get Non-Existent Product
```bash
curl -X GET http://localhost:8080/api/products/999 -v
```

**Response** (404 NOT FOUND):
```
< HTTP/1.1 404 
< Content-Length: 0
```

---

## Testing with Postman

### Import Collection
1. Create a new Collection in Postman
2. Add requests with the following details:

**Request 1: Get All Products**
- Method: `GET`
- URL: `http://localhost:8080/api/products`
- Headers: None required

**Request 2: Get Product by ID**
- Method: `GET`
- URL: `http://localhost:8080/api/products/1`

**Request 3: Create Product**
- Method: `POST`
- URL: `http://localhost:8080/api/products`
- Headers: `Content-Type: application/json`
- Body (JSON):
```json
{
  "name": "New Product",
  "description": "Product description",
  "price": 99.99,
  "quantity": 10
}
```

**Request 4: Update Product**
- Method: `PUT`
- URL: `http://localhost:8080/api/products/1`
- Headers: `Content-Type: application/json`
- Body (JSON):
```json
{
  "name": "Updated Product",
  "description": "Updated description",
  "price": 149.99,
  "quantity": 20
}
```

**Request 5: Delete Product**
- Method: `DELETE`
- URL: `http://localhost:8080/api/products/1`

---

## H2 Console

### Access H2 Web Console
```
http://localhost:8080/h2-console
```

**Connection Details**:
- **JDBC URL**: `jdbc:h2:mem:testdb`
- **User Name**: `sa`
- **Password**: (leave empty)

### SQL Queries

**View all products**:
```sql
SELECT * FROM PRODUCTS;
```

**Count products**:
```sql
SELECT COUNT(*) FROM PRODUCTS;
```

**View table structure**:
```sql
SHOW COLUMNS FROM PRODUCTS;
```

**Insert test data**:
```sql
INSERT INTO PRODUCTS (name, description, price, quantity) 
VALUES ('Test Item', 'Test Description', 99.99, 5);
```

---

## Troubleshooting

### Tests Not Running
**Solution**: Ensure dependencies are downloaded:
```bash
mvn clean install
```

### Application Won't Start
**Check Java version**:
```bash
java -version
# Should be Java 11+
```

### Port Already in Use
```bash
# Find process using port 8080
lsof -i :8080

# Kill the process
kill -9 <PID>
```

### Database Connection Issues
- H2 is in-memory, so data resets on restart
- Add `;DB_CLOSE_ON_EXIT=FALSE` to preserve data if needed
- Edit `application.properties` to use persistent H2 database

---

## Test Results Summary

```
[INFO] Tests run: 17, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
```

**Test Breakdown**:
- ✅ Controller Integration Tests: 9/9 passed
- ✅ Service Unit Tests: 8/8 passed
- ✅ All endpoints tested
- ✅ All CRUD operations validated
- ✅ Error handling verified

---

## Next Steps for Enhancement

1. **Add Validation Tests**
   - Invalid input validation
   - Boundary condition testing
   - Null field handling

2. **Add Performance Tests**
   - Load testing with JMeter
   - Response time benchmarks

3. **Add Security Tests**
   - Authorization testing
   - Input sanitization

4. **Add API Documentation**
   - Swagger/Springfox integration
   - API specification docs

5. **Extend Test Coverage**
   - Repository layer tests
   - Custom validation tests
   - Exception handler tests

