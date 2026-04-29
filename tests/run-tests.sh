#!/bin/bash
# Test suite for Japanese Vocabulary Formatter

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEST_DATA="$SCRIPT_DIR/test-data.txt"
EXPECTED_OUTPUT="$SCRIPT_DIR/expected-output.md"
TEMP_OUTPUT="$SCRIPT_DIR/temp-output.md"

echo "================================"
echo "Japanese Vocabulary Formatter"
echo "Test Suite"
echo "================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counter
TESTS_RUN=0
TESTS_PASSED=0
TESTS_FAILED=0

# Function to run a test
run_test() {
    local test_name="$1"
    local test_command="$2"

    TESTS_RUN=$((TESTS_RUN + 1))
    echo -n "Test $TESTS_RUN: $test_name... "

    if eval "$test_command"; then
        echo -e "${GREEN}✓ PASS${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
        return 0
    else
        echo -e "${RED}✗ FAIL${NC}"
        TESTS_FAILED=$((TESTS_FAILED + 1))
        return 1
    fi
}

echo "Running tests..."
echo ""

# Test 1: Skill file exists
run_test "Skill file exists" "test -f '$SCRIPT_DIR/../format-japanese-vocab.skill'"

# Test 2: Test data file exists
run_test "Test data exists" "test -f '$TEST_DATA'"

# Test 3: Test data is not empty
run_test "Test data not empty" "test -s '$TEST_DATA'"

# Test 4: Examples directory exists
run_test "Examples directory exists" "test -d '$SCRIPT_DIR/../examples'"

# Test 5: Example files exist
run_test "Example 1 exists" "test -f '$SCRIPT_DIR/../examples/example1-nouns.md'"
run_test "Example 2 exists" "test -f '$SCRIPT_DIR/../examples/example2-mixed.md'"
run_test "Example 3 exists" "test -f '$SCRIPT_DIR/../examples/example3-lesson3.md'"

# Test 6: Romaji format validation
run_test "Romaji uses dot separators" "grep -q 'ga·kkou' '$SCRIPT_DIR/../examples/example1-nouns.md'"
run_test "Romaji is lowercase" "grep -E '^[a-z·]+$' '$SCRIPT_DIR/../examples/example1-nouns.md' | head -1 | grep -q '.'"

# Test 7: Formatting validation
run_test "Japanese words are bold" "grep -q '\*\*.*\[名\]\*\*' '$SCRIPT_DIR/../examples/example1-nouns.md'"
run_test "Categories have headers" "grep -q '^##' '$SCRIPT_DIR/../examples/example1-nouns.md'"
run_test "Categories have emoji" "grep -q '📚' '$SCRIPT_DIR/../examples/example1-nouns.md'"

# Test 8: Content validation
run_test "Annotations preserved" "grep -q '\[名\]' '$SCRIPT_DIR/../examples/example1-nouns.md'"
run_test "Chinese translations present" "grep -q '学校' '$SCRIPT_DIR/../examples/example1-nouns.md'"
run_test "Kanji in parentheses preserved" "grep -q '（学校）' '$SCRIPT_DIR/../examples/example1-nouns.md'"

echo ""
echo "================================"
echo "Test Results"
echo "================================"
echo "Total tests run: $TESTS_RUN"
echo -e "${GREEN}Passed: $TESTS_PASSED${NC}"
if [ $TESTS_FAILED -gt 0 ]; then
    echo -e "${RED}Failed: $TESTS_FAILED${NC}"
else
    echo "Failed: 0"
fi
echo ""

if [ $TESTS_FAILED -eq 0 ]; then
    echo -e "${GREEN}✓ All tests passed!${NC}"
    exit 0
else
    echo -e "${RED}✗ Some tests failed${NC}"
    exit 1
fi
