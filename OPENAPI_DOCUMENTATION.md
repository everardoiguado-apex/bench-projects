# OpenAPI & Swagger Documentation

## Overview

The CopilotDemo API now includes full OpenAPI 3.0 documentation with interactive Swagger UI. This provides complete, auto-generated API documentation with the ability to test endpoints directly from the browser.

---

## 🚀 Accessing the Documentation

### Swagger UI (Interactive)
```
http://localhost:8080/swagger-ui.html
```

**Features:**
- Interactive API documentation
- Try endpoints directly in the browser
- Request/response examples
- Parameter validation
- Authentication testing

### OpenAPI JSON Schema
```
http://localhost:8080/v3/api-docs
```

**Content:**
- Complete OpenAPI 3.0 specification
- Machine-readable API definition
- Can be imported into API client tools (Postman, Insomnia, etc.)

---

## 📋 API Documentation

### API Information

**Title:** CopilotDemo Product API
**Version:** 1.0.0
**Description:** A complete RESTful API for managing products with full CRUD operations

**Contact:**
- Name: API Support
- Email: support@example.com
- URL: https://example.com

**License:** Apache 2.0

---

## 🔗 Endpoints Documentation

### 1. Get All Products

**Endpoint:** `GET /api/products`

**Summary:** Get all products
**Description:** Retrieve a list of all available products

**Request:**
```bash
curl -X GET http://localhost:8080/api/products
```

**Response:** 200 OK
```json
[
  {
    "id": 1,
    "name": "Laptop",
    "description": "High-performance laptop with 16GB RAM and 512GB SSD",
    "price": 1299.99,
    "quantity": 15
  },
  {
    "id": 2,
    "name": "Wireless Mouse",
    "description": "Ergonomic wireless mouse with long battery life",
    "price": 29.99,
    "quantity": 50
  }
]
```

**Response Schema:**
- Array of Product objects
- Each Product contains: id (Long), name (String), description (String), price (Double), quantity (Integer)

---

### 2. Get Product by ID

**Endpoint:** `GET /api/products/{id}`

**Summary:** Get product by ID
**Description:** Retrieve a specific product by its unique identifier

**Parameters:**
- `id` (path, required): The product ID (example: 1)

**Request:**
```bash
curl -X GET http://localhost:8080/api/products/1
```

**Success Response:** 200 OK
```json
{
  "id": 1,
  "name": "Laptop",
  "description": "High-performance laptop with 16GB RAM and 512GB SSD",
  "price": 1299.99,
  "quantity": 15
}
```

**Error Response:** 404 Not Found
```json
{
  "timestamp": "2026-04-20T21:10:00.000+00:00",
  "status": 404,
  "error": "Not Found",
  "path": "/api/products/999"
}
```

---

### 3. Create Product

**Endpoint:** `POST /api/products`

**Summary:** Create new product
**Description:** Create a new product in the catalog

**Request Body** (required):
```json
{
  "name": "New Product",
  "description": "Product description",
  "price": 99.99,
  "quantity": 10
}
```

**Request:**
```bash
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "New Product",
    "description": "Product description",
    "price": 99.99,
    "quantity": 10
  }'
```

**Success Response:** 201 Created
```json
{
  "id": 6,
  "name": "New Product",
  "description": "Product description",
  "price": 99.99,
  "quantity": 10
}
```

---

### 4. Update Product

**Endpoint:** `PUT /api/products/{id}`

**Summary:** Update product
**Description:** Update an existing product by its ID

**Parameters:**
- `id` (path, required): The product ID (example: 1)

**Request Body** (required):
```json
{
  "name": "Updated Product",
  "description": "Updated description",
  "price": 149.99,
  "quantity": 20
}
```

**Request:**
```bash
curl -X PUT http://localhost:8080/api/products/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Updated Product",
    "description": "Updated description",
    "price": 149.99,
    "quantity": 20
  }'
```

**Success Response:** 200 OK
```json
{
  "id": 1,
  "name": "Updated Product",
  "description": "Updated description",
  "price": 149.99,
  "quantity": 20
}
```

**Error Response:** 404 Not Found

---

### 5. Delete Product

**Endpoint:** `DELETE /api/products/{id}`

**Summary:** Delete product
**Description:** Delete a product from the catalog by its ID

**Parameters:**
- `id` (path, required): The product ID (example: 1)

**Request:**
```bash
curl -X DELETE http://localhost:8080/api/products/1
```

**Success Response:** 204 No Content
(Empty body)

**Error Response:** 404 Not Found

---

## 📊 Data Models

### Product Schema

**Description:** Product entity representing an item in the catalog

**Properties:**

| Field | Type | Required | Description | Example |
|-------|------|----------|-------------|---------|
| id | Long | No | Unique identifier for the product | 1 |
| name | String | Yes | Product name | "Laptop" |
| description | String | No | Detailed product description | "High-performance laptop with 16GB RAM" |
| price | Double | Yes | Product price in USD | 1299.99 |
| quantity | Integer | Yes | Available quantity in stock | 15 |

**Example:**
```json
{
  "id": 1,
  "name": "Laptop",
  "description": "High-performance laptop with 16GB RAM and 512GB SSD",
  "price": 1299.99,
  "quantity": 15
}
```

---

## 🔄 HTTP Status Codes

| Code | Status | Description |
|------|--------|-------------|
| 200 | OK | Successful GET, PUT request |
| 201 | Created | Successful POST request |
| 204 | No Content | Successful DELETE request |
| 404 | Not Found | Product not found |
| 400 | Bad Request | Invalid request parameters |
| 500 | Internal Server Error | Server error |

---

## 🌐 Content Types

**Request Headers:**
```
Content-Type: application/json
```

**Response Headers:**
```
Content-Type: application/json
Access-Control-Allow-Origin: *
```

---

## 📱 Testing Tools

### Using Swagger UI (Recommended)
1. Start the application: `mvn spring-boot:run`
2. Open browser: `http://localhost:8080/swagger-ui.html`
3. Click on any endpoint to expand
4. Click "Try it out" to test
5. Fill in parameters and click "Execute"

### Using cURL
```bash
# Get all products
curl http://localhost:8080/api/products

# Create product
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","description":"Test","price":99.99,"quantity":5}'

# Get product by ID
curl http://localhost:8080/api/products/1

# Update product
curl -X PUT http://localhost:8080/api/products/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Updated","description":"Updated","price":149.99,"quantity":10}'

# Delete product
curl -X DELETE http://localhost:8080/api/products/1
```

### Using Postman
1. Import from OpenAPI: `http://localhost:8080/v3/api-docs`
2. Collections are auto-generated
3. Test each endpoint

### Using Insomnia
1. Create new request
2. Paste OpenAPI URL: `http://localhost:8080/v3/api-docs`
3. Generate collection from spec

---

## 🔐 CORS Support

The API supports Cross-Origin Resource Sharing (CORS) for all origins:

```
Access-Control-Allow-Origin: *
Access-Control-Max-Age: 3600
```

This allows frontend applications to make requests to the API from any domain.

---

## 📖 OpenAPI Specification

The complete OpenAPI 3.0 specification is available at:
```
http://localhost:8080/v3/api-docs
```

This JSON file contains:
- API metadata (title, version, description, contact, license)
- Server information (development, production)
- All endpoint definitions
- Request/response schemas
- HTTP status codes
- Parameters and examples

### Sample OpenAPI JSON Structure
```json
{
  "openapi": "3.0.1",
  "info": {
    "title": "CopilotDemo Product API",
    "version": "1.0.0",
    "description": "A complete RESTful API for managing products with full CRUD operations",
    "contact": {...},
    "license": {...}
  },
  "servers": [...],
  "paths": {
    "/api/products": {...},
    "/api/products/{id}": {...}
  },
  "components": {
    "schemas": {
      "Product": {...}
    }
  }
}
```

---

## 🎯 Example Scenarios

### Scenario 1: List all products
```bash
GET http://localhost:8080/api/products
```

### Scenario 2: Create and retrieve a product
```bash
# Create
POST http://localhost:8080/api/products
Content-Type: application/json

{
  "name": "iPhone 15",
  "description": "Latest Apple smartphone",
  "price": 999.99,
  "quantity": 25
}

# Response returns id: 6

# Retrieve
GET http://localhost:8080/api/products/6
```

### Scenario 3: Update and delete a product
```bash
# Update
PUT http://localhost:8080/api/products/6
Content-Type: application/json

{
  "name": "iPhone 15 Pro",
  "description": "Latest Apple smartphone with Pro features",
  "price": 1099.99,
  "quantity": 15
}

# Delete
DELETE http://localhost:8080/api/products/6
```

---

## 🔍 Viewing Complete Documentation

For detailed schema information, response headers, and additional properties, access the Swagger UI where you can interact with the live documentation:

```
http://localhost:8080/swagger-ui.html
```

---

## 📝 API Notes

- All timestamps are in UTC
- IDs are auto-generated and immutable
- Price and quantity must be positive numbers
- Name is required for all products
- Description is optional
- All responses are in JSON format

---

## 🚀 Getting Started

1. **Start the application:**
   ```bash
   mvn spring-boot:run
   ```

2. **Open Swagger UI:**
   ```
   http://localhost:8080/swagger-ui.html
   ```

3. **Try an endpoint:**
   - Click on `GET /api/products`
   - Click "Try it out"
   - Click "Execute"
   - View the response

That's it! You now have interactive API documentation.

