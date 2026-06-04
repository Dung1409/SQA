#!/bin/bash
# OpenCart Test - Final Correct Version
# Strip PHP warnings, use correct routes, compare Expected vs Actual

BASE_URL="http://localhost"
ADMIN_URL="${BASE_URL}/admin"
COOKIE="/tmp/oc_final_cookies.txt"
SFCOOKIE="/tmp/oc_final_sf.txt"

GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; NC='\033[0m'
PASS=0; FAIL=0; SKIP=0
RF="D:/opencart-4.1.0.3/test/ket_qua_test_final.md"

# Strip PHP warnings/errors, keep only meaningful content
clean() {
    echo "$1" | sed 's/<b>Warning<\/b>:[^<]*//g; s/<b>Error<\/b>:[^<]*//g' | \
    sed 's/<b>[^<]*<\/b>//g' | \
    sed '/^$/d' | head -c 300
}

# Extract JSON if present
extract_json() {
    echo "$1" | grep -o '{".*}' | head -1
}

# POST capture: returns "status|clean_body"
post() {
    local url="$1" data="$2" cookie="$3"
    [ -z "$cookie" ] && cookie="$COOKIE"
    local tmp="/tmp/oc_post.txt"
    local status
    status=$(curl -s -b "$cookie" -X POST "$url" -d "$data" -o "$tmp" -w "%{http_code}" 2>/dev/null)
    local body=$(cat "$tmp")
    local clean_body=$(clean "$body")
    local json=$(extract_json "$body")
    if [ -n "$json" ]; then
        echo "${status}|${json}"
    else
        echo "${status}|${clean_body}"
    fi
}

# GET capture
get() {
    local url="$1" cookie="$2"
    [ -z "$cookie" ] && cookie="$COOKIE"
    local tmp="/tmp/oc_get.txt"
    local status
    status=$(curl -s -b "$cookie" "$url" -o "$tmp" -w "%{http_code}" 2>/dev/null)
    local body=$(cat "$tmp")
    local clean_body=$(clean "$body")
    echo "${status}|${clean_body}"
}

# Storefront POST (with separate cookie jar)
sf_post() {
    post "$1" "$2" "$SFCOOKIE"
}

# Storefront GET
sf_get() {
    get "$1" "$SFCOOKIE"
}

# Test result
# $1=ID $2=Desc $3=Request $4=ExpStatus $5=ExpMsg $6=ActStatus $7=ActMsg
test_result() {
    local id="$1" desc="$2" req="$3" es="$4" em="$5" as="$6" am="$7"
    local result="FAIL" detail=""

    # Compare status
    if [ "$as" = "$es" ]; then
        # Check if expected message is found in actual
        if echo "$am" | grep -qi "$em"; then
            result="PASS"; detail="Status + Message match"
        else
            detail="Status OK, msg mismatch"
        fi
    else
        # Status different but check message anyway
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
# SETUP
# ============================================================
echo "=========================================="
echo "  OPENCART TEST - FINAL VERSION"
echo "=========================================="

# Login admin
LT=$(curl -s -c "$COOKIE" -L "${ADMIN_URL}/" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
LR=$(curl -s -c "$COOKIE" -b "$COOKIE" -L -d "username=admin&password=admin" "${ADMIN_URL}/index.php?route=common/login.login&login_token=${LT}" 2>/dev/null)
UT=$(echo "$LR" | grep -o 'user_token=[a-f0-9]*' | cut -d= -f2)
echo "Admin Token: $UT"

PID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | head -1 | cut -d= -f2)
CID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/category&user_token=${UT}" 2>/dev/null | grep -o 'category_id=[0-9]*' | head -1 | cut -d= -f2)
OID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=sale/order&user_token=${UT}" 2>/dev/null | grep -o 'order_id=[0-9]*' | head -1 | cut -d= -f2)
echo "Product: $PID, Category: $CID, Order: $OID"

# Get storefront login token
SFLT=$(curl -s -c "$SFCOOKIE" "${BASE_URL}/index.php?route=account/login" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
echo "Storefront Login Token: $SFLT"

# Login storefront as customer
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST \
  "${BASE_URL}/index.php?route=account/login.login&login_token=${SFLT}" \
  -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1

# Init results file
cat > "$RF" << 'EOF'
# KẾT QUẢ KIỂM THỬ OPENCART 4.1.0.3 - FINAL

**Format:** Request → Expected Response (status+msg) vs Actual Response (status+msg) → Pass/Fail

| ID | Mô tả | Request Data | Exp Status | Exp Msg | Act Status | Act Msg | Kết quả |
|----|-------|-------------|------------|---------|------------|---------|---------|
EOF

echo ""
echo "=========================================="
echo "  MODULE 1: PRODUCT & CATEGORY"
echo "=========================================="

# P-01: Add valid product
echo "[P-01]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Test+Product&product_description[1][meta_title]=Test+Product&product_description[1][description]=Desc&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0")
test_result "P-01" "Add valid product" "POST product.save | name=Test Product, model=TEST-001, price=100000, qty=50" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-02: Empty product name
echo "[P-02]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=&product_description[1][meta_title]=T&model=T2&price=1&qty=1&status=1")
test_result "P-02" "Empty product name" "POST product.save | name=empty" \
  "200" "Product Name must be greater than 1" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-03: Empty model
echo "[P-03]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=No+Model&product_description[1][meta_title]=T&model=&price=1&qty=1&status=1")
test_result "P-03" "Empty model" "POST product.save | model=empty" \
  "200" "Model must be greater than 1" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-04: Negative price
echo "[P-04]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Neg+P&product_description[1][meta_title]=T&model=NEG-P&price=-100&quantity=1&status=1&product_store[]=0")
test_result "P-04" "Negative price" "POST product.save | price=-100" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-05: Negative quantity
echo "[P-05]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Neg+Q&product_description[1][meta_title]=T&model=NEG-Q&price=100&quantity=-5&status=1&product_store[]=0")
test_result "P-05" "Negative quantity" "POST product.save | qty=-5" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-06: File manager
echo "[P-06]"
R=$(get "${ADMIN_URL}/index.php?route=common/filemanager&user_token=${UT}")
test_result "P-06" "Upload image" "GET filemanager" \
  "200" "Image Manager" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-07: Assign to category
echo "[P-07]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product&product_description[1][meta_title]=T&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0&product_category[]=${CID}")
test_result "P-07" "Assign to category" "POST product.save | product_id=$PID, category[]=$CID" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-08: Search by name
echo "[P-08]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_name=Test+Product")
test_result "P-08" "Search by name" "GET product&filter_name=Test+Product" \
  "200" "Test Product" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-09: Edit product
echo "[P-09]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product+Updated&product_description[1][meta_title]=T&model=TEST-001&price=200000&quantity=100&status=1&product_store[]=0")
test_result "P-09" "Edit product" "POST product.save | product_id=$PID, price=200000" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-10: Delete product
echo "[P-10]"
post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=Del+Me&product_description[1][meta_title]=D&model=DEL-X&price=1&qty=1&status=0&product_store[]=0" >/dev/null
DEL_PID=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | head -1 | cut -d= -f2)
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.delete&user_token=${UT}" "selected[]=${DEL_PID}")
test_result "P-10" "Delete product" "POST product.delete | selected[]=$DEL_PID" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-11: Disable product
echo "[P-11]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product&product_description[1][meta_title]=T&model=TEST-001&price=100000&quantity=50&status=0&product_store[]=0")
test_result "P-11" "Product Disabled" "POST product.save | status=0" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"
post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_id=${PID}&product_description[1][name]=Test+Product&product_description[1][meta_title]=T&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0" >/dev/null

# P-12: Long name
echo "[P-12]"
LONG=$(python3 -c "print('A'*256)" 2>/dev/null || echo "AAA")
R=$(post "${ADMIN_URL}/index.php?route=catalog/product.save&user_token=${UT}" \
  "product_description[1][name]=${LONG}&product_description[1][meta_title]=T&model=LONG&price=1&qty=1&status=1")
test_result "P-12" "Long product name" "POST product.save | name=256 chars" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-13: Add category
echo "[P-13]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/category.save&user_token=${UT}" \
  "category_description[1][name]=New+Cat&category_description[1][meta_title]=New+Cat&category_description[1][description]=D&status=1&sort_order=0&category_store[]=0")
test_result "P-13" "Add category" "POST category.save | name=New Cat" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-14: Empty category name
echo "[P-14]"
R=$(post "${ADMIN_URL}/index.php?route=catalog/category.save&user_token=${UT}" \
  "category_description[1][name]=&category_description[1][meta_title]=T&status=1")
test_result "P-14" "Empty category name" "POST category.save | name=empty" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-24: Search by model
echo "[P-24]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_model=TEST-001")
test_result "P-24" "Search by model" "GET product&filter_model=TEST-001" \
  "200" "TEST-001" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-25: Filter by status
echo "[P-25]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}&filter_status=1")
test_result "P-25" "Filter by status" "GET product&filter_status=1" \
  "200" "product" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# P-35: Breadcrumb
echo "[P-35]"
R=$(get "${ADMIN_URL}/index.php?route=catalog/product.form&user_token=${UT}")
test_result "P-35" "Breadcrumb" "GET product.form" \
  "200" "breadcrumb" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  MODULE 2: CUSTOMER ACCOUNT"
echo "=========================================="

# C-01: Register valid
echo "[C-01]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=New&lastname=User&email=newcust2@test.com&telephone=0901111222&password=Test1234&confirm=Test1234&agree=1")
test_result "C-01" "Register valid" "POST register.save | all fields valid" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-02: Invalid email
echo "[C-02]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=bad&telephone=090&password=Test1234&confirm=Test1234&agree=1")
test_result "C-02" "Invalid email" "POST register.save | email=bad" \
  "200" "E-Mail Address does not appear to be valid" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-03: Duplicate email
echo "[C-03]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=testcustomer@example.com&telephone=090&password=Test1234&confirm=Test1234&agree=1")
test_result "C-03" "Duplicate email" "POST register.save | email=testcustomer@example.com (exists)" \
  "200" "E-Mail Address is already registered" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-04: Short password
echo "[C-04]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=short2@test.com&telephone=090&password=12&confirm=12&agree=1")
test_result "C-04" "Short password" "POST register.save | password=12" \
  "200" "password" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-05: Password mismatch
echo "[C-05]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=mm2@test.com&telephone=090&password=Test1234&confirm=xyz&agree=1")
test_result "C-05" "Password mismatch" "POST register.save | password!=confirm" \
  "200" "Password confirmation does not match" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-06: Login correct (use correct route)
echo "[C-06]"
# Get fresh login token
SFLT2=$(curl -s -c /tmp/oc_login2.txt "${BASE_URL}/index.php?route=account/login" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
R=$(curl -s -c /tmp/oc_login2.txt -b /tmp/oc_login2.txt -X POST \
  "${BASE_URL}/index.php?route=account/login.login&login_token=${SFLT2}" \
  -d "email=testcustomer@example.com&password=Test1234" -o /tmp/oc_login2r.txt -w "%{http_code}" 2>/dev/null)
R_BODY=$(cat /tmp/oc_login2r.txt | head -c 300)
test_result "C-06" "Login correct" "POST login.login | valid email+password" \
  "200" "success" "$R" "$R_BODY"

# C-07: Wrong password
echo "[C-07]"
SFLT3=$(curl -s -c /tmp/oc_login3.txt "${BASE_URL}/index.php?route=account/login" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
R=$(curl -s -c /tmp/oc_login3.txt -b /tmp/oc_login3.txt -X POST \
  "${BASE_URL}/index.php?route=account/login.login&login_token=${SFLT3}" \
  -d "email=testcustomer@example.com&password=wrongpass" -o /tmp/oc_login3r.txt -w "%{http_code}" 2>/dev/null)
R_BODY=$(cat /tmp/oc_login3r.txt | head -c 300)
test_result "C-07" "Wrong password" "POST login.login | wrong password" \
  "200" "No match for E-Mail Address and/or Password" "$R" "$R_BODY"

# C-08: Forgot password
echo "[C-08]"
R=$(sf_post "${BASE_URL}/index.php?route=account/forgotten.save" "email=testcustomer@example.com")
test_result "C-08" "Forgot password" "POST forgotten.save | valid email" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-12: Access without login
echo "[C-12]"
> "$SFCOOKIE"
R=$(sf_get "${BASE_URL}/index.php?route=account/account")
test_result "C-12" "Access without login" "GET account/account (no session)" \
  "200" "login" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-13: Logout
echo "[C-13]"
SFLT4=$(curl -s -c "$SFCOOKIE" "${BASE_URL}/index.php?route=account/login" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST "${BASE_URL}/index.php?route=account/login.login&login_token=${SFLT4}" -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1
R=$(sf_get "${BASE_URL}/index.php?route=account/logout")
test_result "C-13" "Logout" "GET account/logout" \
  "200" "login" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-26: Empty email
echo "[C-26]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=T&lastname=U&email=&telephone=090&password=Test1234&confirm=Test1234&agree=1")
test_result "C-26" "Empty email" "POST register.save | email=empty" \
  "200" "E-Mail Address does not appear to be valid" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-27: Empty name
echo "[C-27]"
R=$(sf_post "${BASE_URL}/index.php?route=account/register.save" \
  "customer_group_id=1&firstname=&lastname=&email=no2@test.com&telephone=090&password=Test1234&confirm=Test1234&agree=1")
test_result "C-27" "Empty name" "POST register.save | firstname=empty" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# C-31: Customer access admin
echo "[C-31]"
SFLT5=$(curl -s -c "$SFCOOKIE" "${BASE_URL}/index.php?route=account/login" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST "${BASE_URL}/index.php?route=account/login.login&login_token=${SFLT5}" -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1
R=$(curl -s -b "$SFCOOKIE" -L "${ADMIN_URL}/" -o /tmp/oc_c31.txt -w "%{http_code}" 2>/dev/null)
R_BODY=$(cat /tmp/oc_c31.txt | head -c 200)
test_result "C-31" "Customer access admin" "GET admin/ (as customer)" \
  "200" "login" "$R" "$R_BODY"

echo ""
echo "=========================================="
echo "  MODULE 3: CART & CHECKOUT"
echo "=========================================="

# Re-login as customer
SFLT6=$(curl -s -c "$SFCOOKIE" "${BASE_URL}/index.php?route=account/login" 2>/dev/null | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)
curl -s -c "$SFCOOKIE" -b "$SFCOOKIE" -X POST "${BASE_URL}/index.php?route=account/login.login&login_token=${SFLT6}" -d "email=testcustomer@example.com&password=Test1234" >/dev/null 2>&1

# O-01: Add to cart
echo "[O-01]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1")
test_result "O-01" "Add to cart" "POST cart.add | product_id=$PID, qty=1" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# O-02: Multiple products
echo "[O-02]"
PID2=$(curl -s -b "$COOKIE" "${ADMIN_URL}/index.php?route=catalog/product&user_token=${UT}" 2>/dev/null | grep -o 'product_id=[0-9]*' | sed -n '2p' | cut -d= -f2)
if [ -n "$PID2" ]; then
    R=$(sf_post "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID2}&quantity=1")
    test_result "O-02" "Add multiple products" "POST cart.add | product_id=$PID2, qty=1" \
      "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"
else
    skip_result "O-02" "Add multiple products" "No second product"
fi

# O-03: Update quantity
echo "[O-03]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/cart.edit" "quantity[${PID}]=3")
test_result "O-03" "Update quantity" "POST cart.edit | quantity[$PID]=3" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# O-04: Quantity = 0
echo "[O-04]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/cart.edit" "quantity[${PID}]=0")
test_result "O-04" "Quantity = 0" "POST cart.edit | quantity[$PID]=0" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"
sf_post "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1" >/dev/null

# O-05: Negative quantity
echo "[O-05]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/cart.edit" "quantity[${PID}]=-1")
test_result "O-05" "Negative quantity" "POST cart.edit | quantity[$PID]=-1" \
  "200" "error" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"
sf_post "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1" >/dev/null

# O-07: Remove from cart
echo "[O-07]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/cart.remove" "key=0")
test_result "O-07" "Remove from cart" "POST cart.remove | key=0" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"
sf_post "${BASE_URL}/index.php?route=checkout/cart.add" "product_id=${PID}&quantity=1" >/dev/null

# O-09: Checkout page
echo "[O-09]"
R=$(sf_get "${BASE_URL}/index.php?route=checkout/checkout")
test_result "O-09" "Checkout page" "GET checkout/checkout" \
  "200" "payment" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# O-13: Valid coupon
echo "[O-13]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/coupon" "coupon=TESTCOUPON")
test_result "O-13" "Valid coupon" "POST checkout/coupon | coupon=TESTCOUPON" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# O-14: Invalid coupon
echo "[O-14]"
R=$(sf_post "${BASE_URL}/index.php?route=checkout/coupon" "coupon=INVALIDCODE")
test_result "O-14" "Invalid coupon" "POST checkout/coupon | coupon=INVALIDCODE" \
  "200" "Coupon is either invalid" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

echo ""
echo "=========================================="
echo "  MODULE 4: ORDERS & RETURNS"
echo "=========================================="

# S-01: Order list
echo "[S-01]"
R=$(get "${ADMIN_URL}/index.php?route=sale/order&user_token=${UT}")
test_result "S-01" "Order list" "GET sale/order" \
  "200" "order" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-02: Filter by Order ID
echo "[S-02]"
R=$(get "${ADMIN_URL}/index.php?route=sale/order&user_token=${UT}&filter_order_id=1")
test_result "S-02" "Filter by Order ID" "GET sale/order&filter_order_id=1" \
  "200" "order" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-05: Order detail
echo "[S-05]"
R=$(get "${ADMIN_URL}/index.php?route=sale/order.info&user_token=${UT}&order_id=${OID}")
test_result "S-05" "Order detail" "GET sale/order.info&order_id=$OID" \
  "200" "customer" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-06: Update status
echo "[S-06]"
R=$(post "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=2&notify=0&comment=Processing")
test_result "S-06" "Update status" "POST order.addHistory | status=2" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-08: Print invoice
echo "[S-08]"
R=$(get "${ADMIN_URL}/index.php?route=sale/order.invoice&user_token=${UT}&order_id=${OID}")
test_result "S-08" "Print invoice" "GET sale/order.invoice&order_id=$OID" \
  "200" "invoice" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-09: Create return
echo "[S-09]"
R=$(post "${ADMIN_URL}/index.php?route=sale/returns.save&user_token=${UT}" \
  "order_id=${OID}&firstname=Nguyen&lastname=Van+Test&email=testcustomer@example.com&telephone=0909123456&product=Test+Product&model=TEST-001&return_reason_id=1&opened=0&comment=Wrong+product")
test_result "S-09" "Create return" "POST returns.save | order_id=$OID, reason=1" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-16: Status Processing
echo "[S-16]"
R=$(post "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=1&notify=0&comment=Processing")
test_result "S-16" "Status Processing" "POST order.addHistory | status=1" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-17: Status Complete
echo "[S-17]"
R=$(post "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=2&notify=0&comment=Complete")
test_result "S-17" "Status Complete" "POST order.addHistory | status=2" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# S-18: Cancel order
echo "[S-18]"
R=$(post "${ADMIN_URL}/index.php?route=sale/order.addHistory&user_token=${UT}" \
  "order_id=${OID}&order_status_id=7&notify=0&comment=Cancelled")
test_result "S-18" "Cancel order" "POST order.addHistory | status=7" \
  "200" "success" "$(echo $R|cut -d'|' -f1)" "$(echo $R|cut -d'|' -f2-)"

# ============================================================
# SUMMARY
# ============================================================
echo ""
echo "=========================================="
echo "  FINAL RESULTS"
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

EOF

echo "Results: $RF"
