#!/bin/bash
# CopilotDemo API Testing Script
# Run this to test all CRUD endpoints
# Make sure the app is running: mvn spring-boot:run

BASE_URL="http://localhost:8080/api/products"

echo "=========================================="
echo "CopilotDemo API Testing Script"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test 1: GET All Products
echo -e "${BLUE}1. GET All Products${NC}"
echo -e "${YELLOW}Request:${NC} GET $BASE_URL"
echo -e "${YELLOW}Response:${NC}"
curl -s -X GET $BASE_URL | jq '.' | head -30
echo ""
echo ""

# Test 2: GET Product by ID
echo -e "${BLUE}2. GET Product by ID${NC}"
echo -e "${YELLOW}Request:${NC} GET $BASE_URL/1"
echo -e "${YELLOW}Response:${NC}"
curl -s -X GET $BASE_URL/1 | jq '.'
echo ""
echo ""

# Test 3: POST Create Product
echo -e "${BLUE}3. POST Create New Product${NC}"
echo -e "${YELLOW}Request:${NC} POST $BASE_URL"
echo -e "${YELLOW}Body:${NC}"
echo '{
  "name": "USB Flash Drive",
  "description": "High-speed USB 3.0 flash drive, 128GB",
  "price": 45.99,
  "quantity": 75
}' | jq '.'
echo -e "${YELLOW}Response:${NC}"
NEW_ID=$(curl -s -X POST $BASE_URL \
  -H "Content-Type: application/json" \
  -d '{
    "name": "USB Flash Drive",
    "description": "High-speed USB 3.0 flash drive, 128GB",
    "price": 45.99,
    "quantity": 75
  }' | jq '.id')
curl -s -X GET $BASE_URL | jq ".[] | select(.name == \"USB Flash Drive\")"
echo ""
echo ""

# Test 4: PUT Update Product
echo -e "${BLUE}4. PUT Update Product${NC}"
echo -e "${YELLOW}Request:${NC} PUT $BASE_URL/2"
echo -e "${YELLOW}Body:${NC}"
echo '{
  "name": "Wireless Gaming Mouse - Updated",
  "description": "Professional wireless gaming mouse with RGB and 16000 DPI",
  "price": 49.99,
  "quantity": 40
}' | jq '.'
echo -e "${YELLOW}Response:${NC}"
curl -s -X PUT $BASE_URL/2 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Wireless Gaming Mouse - Updated",
    "description": "Professional wireless gaming mouse with RGB and 16000 DPI",
    "price": 49.99,
    "quantity": 40
  }' | jq '.'
echo ""
echo ""

# Test 5: GET Updated Product
echo -e "${BLUE}5. GET Updated Product to Verify${NC}"
echo -e "${YELLOW}Request:${NC} GET $BASE_URL/2"
echo -e "${YELLOW}Response:${NC}"
curl -s -X GET $BASE_URL/2 | jq '.'
echo ""
echo ""

# Test 6: DELETE Product
echo -e "${BLUE}6. DELETE Product${NC}"
PRODUCT_TO_DELETE=$(curl -s -X GET $BASE_URL | jq '.[0].id')
echo -e "${YELLOW}Request:${NC} DELETE $BASE_URL/$PRODUCT_TO_DELETE"
echo -e "${YELLOW}Response Status:${NC}"
curl -s -w "\nHTTP Status: %{http_code}\n" -X DELETE $BASE_URL/$PRODUCT_TO_DELETE
echo ""
echo ""

# Test 7: Verify Deletion
echo -e "${BLUE}7. GET All Products After Deletion${NC}"
echo -e "${YELLOW}Request:${NC} GET $BASE_URL"
echo -e "${YELLOW}Total Products:${NC}"
curl -s -X GET $BASE_URL | jq 'length'
echo ""
echo ""

# Test 8: GET Non-Existent Product (Error Handling)
echo -e "${BLUE}8. GET Non-Existent Product (Error Handling)${NC}"
echo -e "${YELLOW}Request:${NC} GET $BASE_URL/9999"
echo -e "${YELLOW}Response Status:${NC}"
curl -s -w "\nHTTP Status: %{http_code}\n" -X GET $BASE_URL/9999
echo ""
echo ""

# Test 9: Test with Verbose Output
echo -e "${BLUE}9. GET with Verbose Output (Headers)${NC}"
echo -e "${YELLOW}Request:${NC} GET $BASE_URL/1"
echo -e "${YELLOW}Response:${NC}"
curl -i -s -X GET $BASE_URL/1 | head -20
echo ""
echo ""

echo -e "${GREEN}=========================================="
echo "Testing Complete!"
echo "=========================================="
echo ""
echo "Summary:"
echo "✓ GET /api/products - Get all products"
echo "✓ GET /api/products/{id} - Get product by ID"
echo "✓ POST /api/products - Create new product"
echo "✓ PUT /api/products/{id} - Update product"
echo "✓ DELETE /api/products/{id} - Delete product"
echo "✓ Error handling (404, etc)"
echo ""

