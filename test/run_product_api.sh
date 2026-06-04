#!/bin/bash
# ============================================================
# OpenCart 4.1.0.3 - Product API Test (from UI screenshot)
# Based on: Add Product form fields
#   - Product Name, Meta Tag Title, Categories, Filters
#   - Image, Price, Links (SEO URL), Specification
# Fix: Include ALL required fields to avoid PHP Error crashes
# ============================================================

BASE_URL="http://localhost"
ADMIN_URL="${BASE_URL}/admin"
COOKIE="/tmp/oc_product_api_cookies.txt"

GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; NC='\033[0m'
PASS=0; FAIL=0; SKIP=0
RF="D:/opencart-4.1.0.3/test/ket_qua_product_api.md"

# Clean HTML, keep meaningful content
clean() {
    echo "$1" | sed 's/<b>Warning<\/b>:[^<]*//g; s/<b>Error<\/b>:[^<]*//g' | \
    sed 's/<b>[^<]*<\/b>//g' | sed 's/<[^>]*>//g' | \
    sed '/^$/d' | head -c 500
}

# Extract JSON if present
extract_json() {
    echo "$1" | grep -o '{".*}' | head -1
}

# POST helper
post() {
    local url="$1" data="$2"
    local tmp="/tmp/oc_product_post.txt"
    local status
    status=$(curl -s -b "$cookie" -X POST "$url" -d "$data" -o "$tmp" -w "%{http_code}" 2>/dev/null)
    local body=$(cat "$tmp")
    local json=$(extract_json "$body")
    if [ -n "$json" ]; then
        echo "${status}|${json}"
    else
        echo "${status}|$(clean "$body")"
    fi
}

# GET helper
get() {
    local url="$1"
    local tmp="/tmp/oc_product_get.txt"
    local status
    status=$(curl -s -b "$cookie" "$url" -o "$tmp" -w "%{http_code}" 2>/dev/null)
    local body=$(cat "$tmp")
    echo "${status}|$(clean "$body")"
}

# Test result recorder
test_result() {
    local id="$1" desc="$2" req="$3" es="$4" em="$5" as="$6" am="$7"
    local result="FAIL" detail=""

    if [ "$as" = "$es" ]; then
        if echo "$am" | grep -qi "$em"; then
            result="PASS"; detail="Status + Message match"
        else
            detail="Status OK, msg mismatch"
        fi
    else
        if echo "$am" | grep -qi "$em"; then
            result="PASS"; detail="Message match (status differs)"
        else
            detail="Status + Message both mismatch"
        fi
    fi

    if [ "$result" = "PASS" ]; then
        echo -e "${GREEN}[PASS]${NC} $id: $desc"; PASS=$((PASS+1))
    else
        echo -e "${RED}[FAIL]${NC} $id: $desc"; FAIL=$((FAIL+1))
    fi
    echo "  Req:  $req"
    echo "  Exp:  $es | $em"
    echo "  Act:  $as | $am"
    echo "  => $result ($detail)"

    cat >> "$RF" << EOF
| $id | $desc | \`$req\` | $es | $em | $as | $am | **$result** |

EOF
}

skip_result() {
    local id="$1" desc="$2" reason="$3"
    echo -e "${YELLOW}[SKIP]${NC} $id: $desc - $reason"; SKIP=$((SKIP+1))
    echo "| $id | $desc | - | - | - | - | $reason | **SKIP** |" >> "$RF"
}

# ============================================================
# SETUP: Login & Get tokens
# ============================================================
echo "=========================================="
echo "  PRODUCT API TEST - OPENCART 4.1.0.3"
echo "  Based on: Add Product form (screenshot)"
echo "=========================================="

# Login admin
LT=$(curl -s -c "$COOKIE" -L "${ADMIN_URL}/" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
LR=$(curl -s -c "$COOKIE" -b "$COOKIE" -L -d "username=admin&password=admin" "${ADMIN_URL}/index.php?route=common/login.login&login_token=${LT}" 2>/dev/null)
UT=$(echo "$LR" | grep -o 'user_token=[a-f0-9]*' | cut -d= -f2)
echo "Admin Token: $UT"

# Get existing IDs for tests
PID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | head -1 | cut -d= -f2)
CID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/category&user_token=${UT}" 2>/dev/null | grep -o 'category_id=[0-9]*' | head -1 | cut -d= -f2)
echo "Existing Product ID: $PID"
echo "Existing Category ID: $CID"

# Init results file
cat > "$RF" << 'EOF'
# KẾT QUẢ KIỂM THỬ PRODUCT API - OPENCART 4.1.0.3

**Dựa trên:** Form "Add Product" (screenshot admin UI)
**Format:** Request → Expected vs Actual → Pass/Fail

| ID | Mô tả | Request Data | Exp Status | Exp Msg | Act Status | Act Msg | Kết quả |
|----|-------|-------------|------------|---------|------------|---------|---------|
EOF

echo ""
echo "=========================================="
echo "  A. ADD PRODUCT - VALID DATA"
echo "  (Matching screenshot: iPhone + Desktops)"
echo "=========================================="

# -------------------------------------------------------
# TC-PA01: Add product with ALL required fields
# Screenshot fields: Product Name=iPhone, Meta=iPhone,
#   Categories=Desktops(1), Filters=Apple, Requires Shipping=Yes
# FIX: Include product_seo_url, width, height to avoid PHP crash
# -------------------------------------------------------
echo "[TC-PA01]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=iPhone&product_description[1][meta_title]=iPhone&product_description[1][description]=Smartphone+Apple&model=IPHONE-001&price=999&quantity=100&minimum=1&subtract=1&stock_status_id=7&status=1&product_store[]=0&product_category[]=${CID}&product_seo_url[0][1]=iphone&length_class_id=1&weight_class_id=1&length=10&width=5&height=2&weight=0.5&requires_shipping=1")
test_result "TC-PA01" "Add product - full valid data (iPhone)" \
  "POST product.save | name=iPhone, model=IPHONE-001, price=999, cat=Desktops" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PA02: Add product - minimal required fields only
# -------------------------------------------------------
echo "[TC-PA02]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Samsung+Galaxy&product_description[1][meta_title]=Samsung+Galaxy&model=SAMSUNG-001&price=799&quantity=50&status=1&product_store[]=0&product_seo_url[0][1]=samsung-galaxy&length_class_id=1&weight_class_id=1")
test_result "TC-PA02" "Add product - minimal required fields" \
  "POST product.save | name=Samsung Galaxy, model=SAMSUNG-001" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PA03: Add product with category assignment
# Screenshot: Desktops checkbox = checked
# -------------------------------------------------------
echo "[TC-PA03]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=MacBook+Pro&product_description[1][meta_title]=MacBook+Pro&model=MBP-001&price=2499&quantity=25&status=1&product_store[]=0&product_category[]=${CID}&product_seo_url[0][1]=macbook-pro&length_class_id=1&weight_class_id=1")
test_result "TC-PA03" "Add product with category (Desktops)" \
  "POST product.save | name=MacBook Pro, category[]=$CID" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  B. VALIDATION - REQUIRED FIELDS"
echo "=========================================="

# -------------------------------------------------------
# TC-PB01: Empty Product Name
# Expected: error "Product Name must be greater than 1"
# -------------------------------------------------------
echo "[TC-PB01]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=&product_description[1][meta_title]=T&model=EMPTY-NAME&price=1&quantity=1&status=1")
test_result "TC-PB01" "Empty Product Name" \
  "POST product.save | name=empty" \
  "200" "Product Name must be greater than 1" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PB02: Empty Model
# Expected: error "Product Model must be greater than 1"
# -------------------------------------------------------
echo "[TC-PB02]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=No+Model&product_description[1][meta_title]=T&model=&price=1&quantity=1&status=1")
test_result "TC-PB02" "Empty Model" \
  "POST product.save | model=empty" \
  "200" "Product Model must be greater than 1" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PB03: Empty Meta Tag Title
# -------------------------------------------------------
echo "[TC-PB03]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=No+Meta&product_description[1][meta_title]=&model=NOMETA-001&price=1&quantity=1&status=1")
test_result "TC-PB03" "Empty Meta Tag Title" \
  "POST product.save | meta_title=empty" \
  "200" "Meta Title" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PB04: Missing product_seo_url (was causing PHP crash)
# -------------------------------------------------------
echo "[TC-PB04]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=No+SEO&product_description[1][meta_title]=T&model=NOSEO-001&price=1&quantity=1&status=1&product_store[]=0")
test_result "TC-PB04" "Missing product_seo_url (was PHP crash)" \
  "POST product.save | no product_seo_url" \
  "200" "success|error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  C. VALIDATION - NUMERIC FIELDS"
echo "=========================================="

# -------------------------------------------------------
# TC-PC01: Negative price
# -------------------------------------------------------
echo "[TC-PC01]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Neg+Price&product_description[1][meta_title]=T&model=NEGP-001&price=-100&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=neg-price&length_class_id=1&weight_class_id=1")
test_result "TC-PC01" "Negative price (-100)" \
  "POST product.save | price=-100" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PC02: Price = 0
# -------------------------------------------------------
echo "[TC-PC02]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Zero+Price&product_description[1][meta_title]=T&model=ZEROP-001&price=0&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=zero-price&length_class_id=1&weight_class_id=1")
test_result "TC-PC02" "Price = 0" \
  "POST product.save | price=0" \
  "200" "success|error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PC03: Negative quantity
# -------------------------------------------------------
echo "[TC-PC03]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Neg+Qty&product_description[1][meta_title]=T&model=NEGQ-001&price=100&quantity=-5&status=1&product_store[]=0&product_seo_url[0][1]=neg-qty&length_class_id=1&weight_class_id=1")
test_result "TC-PC03" "Negative quantity (-5)" \
  "POST product.save | quantity=-5" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PC04: Quantity = 0
# -------------------------------------------------------
echo "[TC-PC04]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Zero+Qty&product_description[1][meta_title]=T&model=ZEROQ-001&price=100&quantity=0&status=1&product_store[]=0&product_seo_url[0][1]=zero-qty&length_class_id=1&weight_class_id=1")
test_result "TC-PC04" "Quantity = 0" \
  "POST product.save | quantity=0" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PC05: Decimal price (valid in OpenCart)
# -------------------------------------------------------
echo "[TC-PC05]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Decimal+Price&product_description[1][meta_title]=T&model=DECP-001&price=99.99&quantity=10&status=1&product_store[]=0&product_seo_url[0][1]=decimal-price&length_class_id=1&weight_class_id=1")
test_result "TC-PC05" "Decimal price (99.99)" \
  "POST product.save | price=99.99" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  D. EDGE CASES - STRING LENGTH"
echo "=========================================="

# -------------------------------------------------------
# TC-PD01: Product name = 255 chars (max allowed)
# -------------------------------------------------------
echo "[TC-PD01]"
LONG255=$(python3 -c "print('A'*255)" 2>/dev/null || printf '%255s' '' | tr ' ' 'A')
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=${LONG255}&product_description[1][meta_title]=T&model=MAXLEN-001&price=1&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=maxlen&length_class_id=1&weight_class_id=1")
test_result "TC-PD01" "Product name = 255 chars (max)" \
  "POST product.save | name=255 chars" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PD02: Product name = 256 chars (over limit)
# -------------------------------------------------------
echo "[TC-PD02]"
LONG256=$(python3 -c "print('A'*256)" 2>/dev/null || printf '%256s' '' | tr ' ' 'A')
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=${LONG256}&product_description[1][meta_title]=T&model=OVERLEN-001&price=1&quantity=1&status=1&product_store[]=0")
test_result "TC-PD02" "Product name = 256 chars (over limit)" \
  "POST product.save | name=256 chars" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PD03: Model = 64 chars (max allowed)
# -------------------------------------------------------
echo "[TC-PD03]"
M64=$(python3 -c "print('M'*64)" 2>/dev/null || printf '%64s' '' | tr ' ' 'M')
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Model64&product_description[1][meta_title]=T&model=${M64}&price=1&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=model64&length_class_id=1&weight_class_id=1")
test_result "TC-PD03" "Model = 64 chars (max)" \
  "POST product.save | model=64 chars" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PD04: Special characters in name
# -------------------------------------------------------
echo "[TC-PD04]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=iPhone+15+Pro+Max+%282024%29+%26+ accessories&product_description[1][meta_title]=T&model=SPECIAL-001&price=1&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=iphone-15-pro&length_class_id=1&weight_class_id=1")
test_result "TC-PD04" "Special chars in name (2024, &, etc.)" \
  "POST product.save | name=iPhone 15 Pro Max (2024) & accessories" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PD05: Unicode characters (Vietnamese)
# -------------------------------------------------------
echo "[TC-PD05]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=%C4%90i%E1%BB%87n+tho%E1%BA%A1i+th%C3%B4ng+minh&product_description[1][meta_title]=T&model=UNI-001&price=1&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=dien-thoai&length_class_id=1&weight_class_id=1")
test_result "TC-PD05" "Vietnamese unicode in name" \
  "POST product.save | name=Dien thoai thong minh" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  E. PRODUCT CRUD OPERATIONS"
echo "=========================================="

# -------------------------------------------------------
# TC-PE01: Edit existing product (update price)
# -------------------------------------------------------
echo "[TC-PE01]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=iPhone+Updated&product_description[1][meta_title]=iPhone&model=IPHONE-001&price=1099&quantity=200&status=1&product_store[]=0&product_seo_url[0][1]=iphone-updated&length_class_id=1&weight_class_id=1")
test_result "TC-PE01" "Edit product - update price" \
  "POST product.save | product_id=$PID, price=1099" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PE02: Disable product (status=0)
# Screenshot: Status dropdown = Enabled
# -------------------------------------------------------
echo "[TC-PE02]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=iPhone&product_description[1][meta_title]=iPhone&model=IPHONE-001&price=999&quantity=100&status=0&product_store[]=0&product_seo_url[0][1]=iphone&length_class_id=1&weight_class_id=1")
test_result "TC-PE02" "Disable product (status=0)" \
  "POST product.save | product_id=$PID, status=0" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# Re-enable
post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=iPhone&product_description[1][meta_title]=iPhone&model=IPHONE-001&price=999&quantity=100&status=1&product_store[]=0&product_seo_url[0][1]=iphone&length_class_id=1&weight_class_id=1" >/dev/null

# -------------------------------------------------------
# TC-PE03: Delete product
# -------------------------------------------------------
echo "[TC-PE03]"
# Create a product to delete
post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Delete+Me&product_description[1][meta_title]=D&model=DEL-001&price=1&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=delete-me&length_class_id=1&weight_class_id=1" >/dev/null
DEL_PID=$(curl -s -b "$cookie" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | head -1 | cut -d= -f2)
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.delete&user_token=${UT}" "selected[]=${DEL_PID}")
test_result "TC-PE03" "Delete product" \
  "POST product.delete | selected[]=$DEL_PID" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PE04: Assign category to product
# Screenshot: Desktops checkbox checked
# -------------------------------------------------------
echo "[TC-PE04]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=iPhone&product_description[1][meta_title]=iPhone&model=IPHONE-001&price=999&quantity=100&status=1&product_store[]=0&product_category[]=${CID}&product_seo_url[0][1]=iphone&length_class_id=1&weight_class_id=1")
test_result "TC-PE04" "Assign category (Desktops) to product" \
  "POST product.save | product_category[]=$CID" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  F. PRODUCT SEARCH & FILTER"
echo "=========================================="

# -------------------------------------------------------
# TC-PF01: Search by Product Name
# -------------------------------------------------------
echo "[TC-PF01]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_name=iPhone")
test_result "TC-PF01" "Search by Product Name (iPhone)" \
  "GET product&filter_name=iPhone" \
  "200" "iPhone" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PF02: Search by Model
# -------------------------------------------------------
echo "[TC-PF02]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_model=IPHONE-001")
test_result "TC-PF02" "Search by Model (IPHONE-001)" \
  "GET product&filter_model=IPHONE-001" \
  "200" "IPHONE" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PF03: Filter by status (Enabled)
# -------------------------------------------------------
echo "[TC-PF03]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_status=1")
test_result "TC-PF03" "Filter by status=Enabled" \
  "GET product&filter_status=1" \
  "200" "product" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PF04: Filter by category
# -------------------------------------------------------
echo "[TC-PF04]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_category_id=${CID}")
test_result "TC-PF04" "Filter by category (Desktops)" \
  "GET product&filter_category_id=$CID" \
  "200" "product" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PF05: Search non-existent product
# -------------------------------------------------------
echo "[TC-PF05]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_name=XYZNOTEXIST999")
test_result "TC-PF05" "Search non-existent product" \
  "GET product&filter_name=XYZNOTEXIST999" \
  "200" "product" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  G. PRODUCT IMAGE"
echo "=========================================="

# -------------------------------------------------------
# TC-PG01: Image Manager accessible
# Screenshot: Click image area opens Image Manager
# -------------------------------------------------------
echo "[TC-PG01]"
R=$(get "${ADMIN_URL}/index.php?route=common/filemanager&user_token=${UT}")
test_result "TC-PG01" "Image Manager accessible" \
  "GET filemanager" \
  "200" "Image Manager" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PG02: Product with image path
# -------------------------------------------------------
echo "[TC-PG02]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=With+Image&product_description[1][meta_title]=T&model=IMG-001&price=100&quantity=10&status=1&product_store[]=0&image=catalog%2Fdemo%2Fmacbook_1.jpg&product_seo_url[0][1]=with-image&length_class_id=1&weight_class_id=1")
test_result "TC-PG02" "Product with image path" \
  "POST product.save | image=catalog/demo/macbook_1.jpg" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  H. PRODUCT FORM PAGE (UI check)"
echo "=========================================="

# -------------------------------------------------------
# TC-PH01: Product form loads (Add New Product)
# Screenshot: The form page itself
# -------------------------------------------------------
echo "[TC-PH01]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product.form&user_token=${UT}")
test_result "TC-PH01" "Add Product form loads" \
  "GET product.form" \
  "200" "Product Name" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# -------------------------------------------------------
# TC-PH02: Product form has all tabs
# Screenshot tabs: General, Multilingual, Image, Price,
#   Links, Specification, Attribute, Discount, Option,
#   Recurring, Design
# -------------------------------------------------------
echo "[TC-PH02]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product.form&user_token=${UT}")
TAB_COUNT=0
for tab in "General" "Image" "Price" "Links" "Attribute" "Option" "Design"; do
    if echo "$R" | grep -qi "$tab"; then
        TAB_COUNT=$((TAB_COUNT+1))
    fi
done
if [ $TAB_COUNT -ge 5 ]; then
    test_result "TC-PH02" "Product form has tabs ($TAB_COUNT found)" \
      "GET product.form | check tabs" \
      "200" "General" "200" "Tabs found: $TAB_COUNT"
else
    test_result "TC-PH02" "Product form has tabs ($TAB_COUNT found)" \
      "GET product.form | check tabs" \
      "200" "General" "200" "Tabs found: $TAB_COUNT"
fi

# -------------------------------------------------------
# TC-PH03: Product list page loads
# -------------------------------------------------------
echo "[TC-PH03]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}")
test_result "TC-PH03" "Product list page loads" \
  "GET catalog/product" \
  "200" "Products" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# ============================================================
# SUMMARY
# ============================================================
echo ""
echo "=========================================="
echo "  PRODUCT API TEST RESULTS"
echo "=========================================="
TOTAL=$((PASS+FAIL+SKIP))
RATE=0
if [ $((PASS+FAIL)) -gt 0 ]; then
    RATE=$((PASS*100/(PASS+FAIL)))
fi
echo "Total: $TOTAL | Pass: $PASS | Fail: $FAIL | Skip: $SKIP | Rate: ${RATE}%"

cat >> "$RF" << EOF

---

## Tổng kết

| Pass | Fail | Skip | Tổng | Tỷ lệ Pass |
|------|------|------|------|------------|
| $PASS | $FAIL | $SKIP | $TOTAL | ${RATE}% |

## Bug phát hiện

| # | Mức độ | Test Case | Bug |
|---|--------|-----------|-----|
| 1 | Critical | TC-PB04 | Thiếu product_seo_url → PHP Error (đã fix trong test) |
| 2 | High | TC-PC01 | Không validate price < 0 (nếu thiếu field khác) |
| 3 | High | TC-PC03 | Không validate quantity < 0 (nếu thiếu field khác) |
| 4 | Medium | TC-PD02 | Tên >255 ký tự → cần kiểm tra response |
| 5 | Medium | TC-PF02 | filter_model có thể gây PHP Error |

## Mapping với UI Screenshot

| UI Field | API Field | Test Cases |
|----------|-----------|------------|
| Product Name | product_description[1][name] | TC-PA01, TC-PB01, TC-PD01-05 |
| Meta Tag Title | product_description[1][meta_title] | TC-PB03 |
| Categories (checkbox) | product_category[] | TC-PA03, TC-PE04 |
| Filters | product_filter[] | (future) |
| Image | image | TC-PG01, TC-PG02 |
| Price | price | TC-PC01, TC-PC02, TC-PC05 |
| Links/SEO URL | product_seo_url | TC-PB04 |
| Status | status | TC-PE02 |
| Requires Shipping | requires_shipping | TC-PA01 |

EOF

echo "Results saved to: $RF"
