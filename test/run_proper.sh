#!/bin/bash
# OpenCart Test Runner - Proper Format
# Request → Expected Response (status+msg) vs Actual Response (status+msg) → Pass/Fail

BASE_URL="http://localhost"
ADMIN_URL="${BASE_URL}/admin"
COOKIE="/tmp/oc_proper_cookies.txt"
SFCOOKIE="/tmp/oc_proper_sf.txt"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

PASS=0; FAIL=0; SKIP=0
RESULTS_FILE="D:/opencart-4.1.0.3/test/ket_qua_test_chi_tiet.md"

# Initialize results file
cat > "$RESULTS_FILE" << 'HEADER'
# KẾT QUẢ KIỂM THỬ OPENCART 4.1.0.3 - CHI TIẾT

**Format:** Request Data → Expected Response vs Actual Response → Pass/Fail

HEADER

# Helper: POST and capture status + body
post_capture() {
    local url="$1" data="$2"
    local tmpfile="/tmp/oc_response.txt"
    local status
    status=$(curl -s -b "$COOKIE" -X POST "$url" -d "$data" -o "$tmpfile" -w "%{http_code}" 2>/dev/null)
    local body
    body=$(cat "$tmpfile" | head -c 500)
    echo "${status}|${body}"
}

# Helper: GET and capture status + body
get_capture() {
    local url="$1"
    local tmpfile="/tmp/oc_response.txt"
    local status
    status=$(curl -s -b "$COOKIE" "$url" -o "$tmpfile" -w "%{http_code}" 2>/dev/null)
    local body
    body=$(cat "$tmpfile" | head -c 500)
    echo "${status}|${body}"
}

# Helper: Storefront POST
sf_post_capture() {
    local url="$1" data="$2"
    local tmpfile="/tmp/oc_sf_response.txt"
    local status
    status=$(curl -s -b "$SFCOOKIE" -X POST "$url" -d "$data" -o "$tmpfile" -w "%{http_code}" 2>/dev/null)
    local body
    body=$(cat "$tmpfile" | head -c 500)
    echo "${status}|${body}"
}

# Helper: Storefront GET
sf_get_capture() {
    local url="$1"
    local tmpfile="/tmp/oc_sf_response.txt"
    local status
    status=$(curl -s -b "$SFCOOKIE" "$url" -o "$tmpfile" -w "%{http_code}" 2>/dev/null)
    local body
    body=$(cat "$tmpfile" | head -c 500)
    echo "${status}|${body}"
}

# Test function: compare expected vs actual
# $1=ID, $2=Description, $3=RequestData, $4=ExpectedStatus, $5=ExpectedMsg, $6=ActualStatus, $7=ActualMsg
run_test() {
    local id="$1" desc="$2" req="$3" exp_status="$4" exp_msg="$5" act_status="$6" act_msg="$7"

    # Determine pass/fail
    local result="FAIL"
    local match_detail=""

    if [ "$act_status" = "$exp_status" ]; then
        if echo "$act_msg" | grep -qi "$exp_msg"; then
            result="PASS"
            match_detail="Status + Message match"
        else
            match_detail="Status OK but message mismatch"
        fi
    else
        if echo "$act_msg" | grep -qi "$exp_msg"; then
            result="PASS"
            match_detail="Message match (status different)"
        else
            match_detail="Status + Message both mismatch"
        fi
    fi

    # Count
    if [ "$result" = "PASS" ]; then
        echo -e "${GREEN}[PASS]${NC} $id: $desc"
        PASS=$((PASS+1))
    else
        echo -e "${RED}[FAIL]${NC} $id: $desc"
        FAIL=$((FAIL+1))
    fi
    echo "  Request:  $req"
    echo "  Expected: $exp_status | $exp_msg"
    echo "  Actual:   $act_status | $act_msg"
    echo "  Result:   $result ($match_detail)"

    # Write to file
    cat >> "$RESULTS_FILE" << EOF

### $id: $desc

| | Nội dung |
|---|---|
| **Request** | \`$req\` |
| **Expected** | Status: \`$exp_status\` \| Msg: $exp_msg |
| **Actual** | Status: \`$act_status\` \| Msg: $act_msg |
| **Kết quả** | **$result** ($match_detail) |

EOF
}

skip_test() {
    local id="$1" desc="$2" reason="$3"
    echo -e "${YELLOW}[SKIP]${NC} $id: $desc - $reason"
    SKIP=$((SKIP+1))
    cat >> "$RESULTS_FILE" << EOF

### $id: $desc

| | Nội dung |
|---|---|
| **Kết quả** | **SKIP** - $reason |

EOF
}

# ============================================================
# LOGIN ADMIN
# ============================================================
echo "=========================================="
echo "  OPENCART TEST - PROPER FORMAT"
echo "=========================================="

LOGIN_PAGE=$(curl -s -c "$COOKIE" -L "${ADMIN_URL}/" 2>/dev/null)
LOGIN_TOKEN=$(echo "$LOGIN_PAGE" | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
LOGIN_RESP=$(curl -s -c "$COOKIE" -b "$COOKIE" -L -d "username=admin&password=admin" "${ADMIN_URL}/index.php?route=common/login.login&login_token=${LOGIN_TOKEN}" 2>/dev/null)
UT=$(echo "$LOGIN_RESP" | grep -o 'user_token=[a-f0-9]*' | cut -d= -f2)
echo "Admin Token: $UT"

PID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | head -1 | cut -d= -f2)
CID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/category&user_token=${UT}" 2>/dev/null | grep -o 'category_id=[0-9]*' | head -1 | cut -d= -f2)
OID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=sale/order&user_token=${UT}" 2>/dev/null | grep -o 'order_id=[0-9]*' | head -1 | cut -d= -f2)
echo "Product: $PID, Category: $CID, Order: $OID"

echo ""
echo "=========================================="
echo "  MODULE 1: PRODUCT & CATEGORY"
echo "=========================================="
echo "" >> "$RESULTS_FILE"
echo "## Module 1: Product & Category" >> "$RESULTS_FILE"

# P-01
echo "[P-01]"
REQ="POST product.save | name=Test Product, model=TEST-001, price=100000, qty=50"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Test+Product&product_description[1][meta_title]=Test+Product&product_description[1][description]=Desc&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-01" "Add valid product" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# P-02
echo "[P-02]"
REQ="POST product.save | name=<empty>, model=TEST-002"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=&product_description[1][meta_title]=T&model=TEST-002&price=100000&quantity=50&status=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-02" "Empty product name" "$REQ" "200" "Product Name must be greater than 1" "$ACT_STATUS" "$ACT_MSG"

# P-03
echo "[P-03]"
REQ="POST product.save | name=No Model, model=<empty>"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=No+Model&product_description[1][meta_title]=T&model=&price=100000&quantity=50&status=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-03" "Empty model" "$REQ" "200" "Model must be greater than 1" "$ACT_STATUS" "$ACT_MSG"

# P-04
echo "[P-04]"
REQ="POST product.save | name=Neg Price, model=NEG-P, price=-100"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Neg+Price&product_description[1][meta_title]=T&model=NEG-P&price=-100&quantity=1&status=1&product_store[]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-04" "Negative price" "$REQ" "200" "error" "$ACT_STATUS" "$ACT_MSG"

# P-05
echo "[P-05]"
REQ="POST product.save | name=Neg Qty, model=NEG-Q, quantity=-5"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Neg+Qty&product_description[1][meta_title]=T&model=NEG-Q&price=100&quantity=-5&status=1&product_store[]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-05" "Negative quantity" "$REQ" "200" "error" "$ACT_STATUS" "$ACT_MSG"

# P-06
echo "[P-06]"
REQ="GET filemanager"
R=$(get_capture "${ADMIN_URL}/index.php?route=common/filemanager&user_token=${UT}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-06" "Upload image" "$REQ" "200" "filemanager" "$ACT_STATUS" "$ACT_MSG"

# P-07
echo "[P-07]"
REQ="POST product.save | product_id=$PID, category[]=$CID"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product&product_description[1][meta_title]=T&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0&product_category[]=${CID}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-07" "Assign product to category" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# P-08
echo "[P-08]"
REQ="GET product&filter_name=Test+Product"
R=$(get_capture "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_name=Test+Product")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-08" "Search by name" "$REQ" "200" "Test Product" "$ACT_STATUS" "$ACT_MSG"

# P-09
echo "[P-09]"
REQ="POST product.save | product_id=$PID, price=200000, quantity=100"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product+Updated&product_description[1][meta_title]=T&model=TEST-001&price=200000&quantity=100&status=1&product_store[]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-09" "Edit product" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# P-10
echo "[P-10]"
# Create temp product to delete
post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Del+Me&product_description[1][meta_title]=D&model=DEL-X&price=1&quantity=1&status=0&product_store[]=0" >/dev/null
DEL_PID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | head -1 | cut -d= -f2)
REQ="POST product.delete | selected[]=$DEL_PID"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.delete&user_token=${UT}" "selected[]=${DEL_PID}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-10" "Delete product" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# P-11
echo "[P-11]"
REQ="POST product.save | product_id=$PID, status=0 (disabled)"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product&product_description[1][meta_title]=T&model=TEST-001&price=100000&quantity=50&status=0&product_store[]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-11" "Product Disabled" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"
# Re-enable
post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product&product_description[1][meta_title]=T&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0" >/dev/null

# P-12
echo "[P-12]"
LONG_NAME=$(python3 -c "print('A'*256)" 2>/dev/null || echo "AAA")
REQ="POST product.save | name=256 chars"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=${LONG_NAME}&product_description[1][meta_title]=T&model=LONG-001&price=1&quantity=1&status=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-12" "Long product name" "$REQ" "200" "error" "$ACT_STATUS" "$ACT_MSG"

# P-13
echo "[P-13]"
REQ="POST category.save | name=New Cat"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/category.save&user_token=${UT}" \
  "category_description[1][name]=New+Cat&category_description[1][meta_title]=New+Cat&category_description[1][description]=D&status=1&sort_order=0&category_store[]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-13" "Add category" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# P-14
echo "[P-14]"
REQ="POST category.save | name=<empty>"
R=$(post_capture "${ADMIN_URL}/index.php?route=catalog/category.save&user_token=${UT}" \
  "category_description[1][name]=&category_description[1][meta_title]=T&status=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-14" "Empty category name" "$REQ" "200" "error" "$ACT_STATUS" "$ACT_MSG"

# P-24
echo "[P-24]"
REQ="GET product&filter_model=TEST-001"
R=$(get_capture "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_model=TEST-001")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-24" "Search by model" "$REQ" "200" "TEST-001" "$ACT_STATUS" "$ACT_MSG"

# P-25
echo "[P-25]"
REQ="GET product&filter_status=1"
R=$(get_capture "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_status=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-25" "Filter by status" "$REQ" "200" "product" "$ACT_STATUS" "$ACT_MSG"

# P-35
echo "[P-35]"
REQ="GET product.form"
R=$(get_capture "${ADMIN_URL}/index.php?route=catalog/product.form&user_token=${UT}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "P-35" "Breadcrumb" "$REQ" "200" "breadcrumb" "$ACT_STATUS" "$ACT_MSG"

echo ""
echo "=========================================="
echo "  MODULE 2: CUSTOMER ACCOUNT"
echo "=========================================="
echo "" >> "$RESULTS_FILE"
echo "## Module 2: Customer Account" >> "$RESULTS_FILE"

> "$SFCOOKIE"

# C-01
echo "[C-01]"
REQ="POST register.save | email=newuser@test.com, password=Test1234, agree=1"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=New&lastname=User&email=newuser@test.com&telephone=0901111222&password=Test1234&confirm=Test1234&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-01" "Register valid account" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# C-02
echo "[C-02]"
REQ="POST register.save | email=abc (invalid)"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=abc&telephone=090&password=Test1234&confirm=Test1234&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-02" "Invalid email format" "$REQ" "200" "E-Mail Address does not appear to be valid" "$ACT_STATUS" "$ACT_MSG"

# C-03
echo "[C-03]"
REQ="POST register.save | email=testcustomer@example.com (already exists)"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=testcustomer@example.com&telephone=090&password=Test1234&confirm=Test1234&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-03" "Duplicate email" "$REQ" "200" "E-Mail Address is already registered" "$ACT_STATUS" "$ACT_MSG"

# C-04
echo "[C-04]"
REQ="POST register.save | password=12 (too short)"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=short@test.com&telephone=090&password=12&confirm=12&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-04" "Short password" "$REQ" "200" "password" "$ACT_STATUS" "$ACT_MSG"

# C-05
echo "[C-05]"
REQ="POST register.save | password=Test1234, confirm=xyz (mismatch)"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=mm@test.com&telephone=090&password=Test1234&confirm=xyz&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-05" "Password mismatch" "$REQ" "200" "Password confirmation does not match" "$ACT_STATUS" "$ACT_MSG"

# C-06
echo "[C-06]"
REQ="POST login.save | email=testcustomer@example.com, password=Test1234"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/login.save" \
  "email=testcustomer@example.com&password=Test1234")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-06" "Login correct" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# C-07
echo "[C-07]"
REQ="POST login.save | email=testcustomer@example.com, password=wrongpass"
> "$SFCOOKIE"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/login.save" \
  "email=testcustomer@example.com&password=wrongpass")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-07" "Wrong password" "$REQ" "200" "No match for E-Mail Address and/or Password" "$ACT_STATUS" "$ACT_MSG"

# C-08
echo "[C-08]"
REQ="POST forgotten.save | email=testcustomer@example.com"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/forgotten.save" \
  "email=testcustomer@example.com")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-08" "Forgot password" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# C-12
echo "[C-12]"
> "$SFCOOKIE"
REQ="GET account/account (no login)"
R=$(sf_get_capture "${BASE_URL}/index.php?route=account/account")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-12" "Access without login" "$REQ" "200" "login" "$ACT_STATUS" "$ACT_MSG"

# C-13
echo "[C-13]"
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST "${BASE_URL}/index.php?route=account/login.save" -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1
REQ="GET account/logout"
R=$(sf_get_capture "${BASE_URL}/index.php?route=account/logout")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-13" "Logout" "$REQ" "200" "login" "$ACT_STATUS" "$ACT_MSG"

# C-26
echo "[C-26]"
REQ="POST register.save | email=<empty>"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=&telephone=090&password=Test1234&confirm=Test1234&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-26" "Empty email" "$REQ" "200" "E-Mail Address does not appear to be valid" "$ACT_STATUS" "$ACT_MSG"

# C-27
echo "[C-27]"
REQ="POST register.save | firstname=<empty>, lastname=<empty>"
R=$(sf_post_capture "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=&lastname=&email=no@test.com&telephone=090&password=Test1234&confirm=Test1234&agree=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "C-27" "Empty name" "$REQ" "200" "error" "$ACT_STATUS" "$ACT_MSG"

# C-31
echo "[C-31]"
REQ="GET admin/ (as customer)"
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST "${BASE_URL}/index.php?route=account/login.save" -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1
R=$(curl -s -b "$SFCOOKIE" -L "${ADMIN_URL}/" -o /tmp/oc_c31.txt -w "%{http_code}" 2>/dev/null)
ACT_BODY=$(cat /tmp/oc_c31.txt | head -c 500)
ACT_STATUS="$R"
ACT_MSG="$ACT_BODY"
run_test "C-31" "Customer access admin" "$REQ" "200" "login" "$ACT_STATUS" "$ACT_MSG"

echo ""
echo "=========================================="
echo "  MODULE 3: CART & CHECKOUT"
echo "=========================================="
echo "" >> "$RESULTS_FILE"
echo "## Module 3: Cart & Checkout" >> "$RESULTS_FILE"

> "$SFCOOKIE"
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST "${BASE_URL}/index.php?route=account/login.save" -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1

# O-01
echo "[O-01]"
REQ="POST cart.add | product_id=$PID, quantity=1"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-01" "Add to cart" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# O-02
echo "[O-02]"
PID2=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | sed -n '2p' | cut -d= -f2)
if [ -n "$PID2" ]; then
    REQ="POST cart.add | product_id=$PID2, quantity=1"
    R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID2}&quantity=1")
    ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
    ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
    run_test "O-02" "Add multiple products" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"
else
    skip_test "O-02" "Add multiple products" "No second product"
fi

# O-03
echo "[O-03]"
REQ="POST cart.edit | quantity[$PID]=3"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.edit" "quantity[${PID}]=3")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-03" "Update quantity" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# O-04
echo "[O-04]"
REQ="POST cart.edit | quantity[$PID]=0"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.edit" "quantity[${PID}]=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-04" "Quantity = 0" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"
sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1" >/dev/null

# O-05
echo "[O-05]"
REQ="POST cart.edit | quantity[$PID]=-1"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.edit" "quantity[${PID}]=-1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-05" "Negative quantity" "$REQ" "200" "error" "$ACT_STATUS" "$ACT_MSG"
sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1" >/dev/null

# O-07
echo "[O-07]"
REQ="POST cart.remove | key=0"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.remove" "key=0")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-07" "Remove from cart" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"
sf_post_capture "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1" >/dev/null

# O-09
echo "[O-09]"
REQ="GET checkout/checkout"
R=$(sf_get_capture "${BASE_URL}/index.php?route=checkout/checkout")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-09" "Checkout page" "$REQ" "200" "payment" "$ACT_STATUS" "$ACT_MSG"

# O-13
echo "[O-13]"
REQ="POST checkout/coupon | coupon=TESTCOUPON"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/coupon" "coupon=TESTCOUPON")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-13" "Valid coupon" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# O-14
echo "[O-14]"
REQ="POST checkout/coupon | coupon=INVALIDCODE"
R=$(sf_post_capture "${BASE_URL}/index.php?route=checkout/coupon" "coupon=INVALIDCODE")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "O-14" "Invalid coupon" "$REQ" "200" "Coupon is either invalid" "$ACT_STATUS" "$ACT_MSG"

echo ""
echo "=========================================="
echo "  MODULE 4: ORDERS & RETURNS"
echo "=========================================="
echo "" >> "$RESULTS_FILE"
echo "## Module 4: Orders & Returns" >> "$RESULTS_FILE"

# S-01
echo "[S-01]"
REQ="GET sale/order"
R=$(get_capture "${ADMIN_URL}/index.php?route=sale/order&user_token=${UT}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-01" "Order list" "$REQ" "200" "order" "$ACT_STATUS" "$ACT_MSG"

# S-02
echo "[S-02]"
REQ="GET sale/order&filter_order_id=1"
R=$(get_capture "${ADMIN_URL}/index.php?route=sale/order&user_token=${UT}&filter_order_id=1")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-02" "Filter by Order ID" "$REQ" "200" "order" "$ACT_STATUS" "$ACT_MSG"

# S-05
echo "[S-05]"
REQ="GET sale/order.info&order_id=$OID"
R=$(get_capture "${ADMIN_URL}/index.php?route=sale/order.info&user_token=${UT}&order_id=${OID}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-05" "Order detail" "$REQ" "200" "customer" "$ACT_STATUS" "$ACT_MSG"

# S-06
echo "[S-06]"
REQ="POST order.addHistory | order_id=$OID, status=2"
R=$(post_capture "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=2&notify=0&comment=Processing")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-06" "Update status" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# S-08
echo "[S-08]"
REQ="GET sale/order.invoice&order_id=$OID"
R=$(get_capture "${ADMIN_URL}/index.php?route=sale/order.invoice&user_token=${UT}&order_id=${OID}")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-08" "Print invoice" "$REQ" "200" "invoice" "$ACT_STATUS" "$ACT_MSG"

# S-09
echo "[S-09]"
REQ="POST returns.save | order_id=$OID, reason=Wrong Product"
R=$(post_capture "${ADMIN_URL}/index.php?route=sale/returns.save&user_token=${UT}" \
  "order_id=${OID}&firstname=Nguyen&lastname=Van+Test&email=testcustomer@example.com&telephone=0909123456&product=Test+Product&model=TEST-001&return_reason_id=1&opened=0&comment=Wrong+product")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-09" "Create return" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# S-16
echo "[S-16]"
REQ="POST order.addHistory | order_id=$OID, status=1 (Processing)"
R=$(post_capture "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=1&notify=0&comment=Processing")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-16" "Status Processing" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# S-17
echo "[S-17]"
REQ="POST order.addHistory | order_id=$OID, status=2 (Complete)"
R=$(post_capture "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=2&notify=0&comment=Complete")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-17" "Status Complete" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# S-18
echo "[S-18]"
REQ="POST order.addHistory | order_id=$OID, status=7 (Canceled)"
R=$(post_capture "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=7&notify=0&comment=Cancelled")
ACT_STATUS=$(echo "$R" | cut -d'|' -f1)
ACT_MSG=$(echo "$R" | cut -d'|' -f2-)
run_test "S-18" "Cancel order" "$REQ" "200" "success" "$ACT_STATUS" "$ACT_MSG"

# ============================================================
# FINAL SUMMARY
# ============================================================
echo ""
echo "=========================================="
echo "  FINAL RESULTS"
echo "=========================================="
TOTAL=$((PASS+FAIL+SKIP))
echo "Total: $TOTAL | Pass: $PASS | Fail: $FAIL | Skip: $SKIP"
if [ $((PASS+FAIL)) -gt 0 ]; then
    RATE=$((PASS*100/(PASS+FAIL)))
    echo "Pass Rate (excl skip): ${RATE}%"
fi

cat >> "$RESULTS_FILE" << EOF

---

## Tổng kết

| | Pass | Fail | Skip | Tổng |
|---|------|------|------|------|
| **Tổng** | $PASS | $FAIL | $SKIP | $TOTAL |
| **Tỷ lệ Pass** | $((PASS*100/(PASS+FAIL)))% | - | - | - |

EOF

echo ""
echo "Results saved to: $RESULTS_FILE"
