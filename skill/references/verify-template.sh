# Verify Script Templates

Language-specific templates for `.harness/verify.sh`. Make executable with `chmod +x .harness/verify.sh`.

Each verify.sh has 3 mandatory gates:
1. **Architecture purity** — Law 4: domain/ must not import infrastructure/ or config/
2. **Code quality** — lint + type-check + tests
3. **TDD order** — check that tests were committed before or together with implementation

---

## Python (uv + ruff + mypy + pytest)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

# Gate 1: Architecture Purity (Law 4)
echo "[GATE 1/3] Checking architecture purity (Law 4)..."
DOMAIN_INFRA=$(grep -rn "from src.infrastructure\|from src.config\|import src.infrastructure\|import src.config" src/domain/ 2>/dev/null || true)
if [ -n "$DOMAIN_INFRA" ]; then
    echo "FAIL: Law 4 violated — domain/ imports infrastructure/ or config/:"
    echo "$DOMAIN_INFRA"
    exit 1
fi
echo "✓ Law 4 purity passed"

# Gate 2: Lint + Type-check + Tests
echo "[GATE 2/3] Running Ruff linter..."
ruff check .

echo "[GATE 2/3] Running MyPy type checker..."
mypy src/

echo "[GATE 2/3] Running tests with coverage..."
pytest tests/ -v --cov=src --cov-fail-under=80

# Gate 3: TDD Order (git log check)
echo "[GATE 3/3] Checking TDD commit order..."
for test_file in tests/**/test_*.py; do
    [ -f "$test_file" ] || continue
    src_file=$(echo "$test_file" | sed 's|tests/|src/|;s|/test_|_/|;s|__test__|__|')
    src_file=$(echo "$src_file" | sed 's|_test\.py$|\.py|')

    if [ ! -f "$src_file" ]; then
        continue
    fi

    test_first=$(git log --follow --format="%ct" -- "$test_file" | tail -1)
    src_first=$(git log --follow --format="%ct" -- "$src_file" | tail -1)

    if [ -n "$test_first" ] && [ -n "$src_first" ]; then
        if [ "$test_first" -gt "$src_first" ]; then
            echo "WARN: $test_file committed after $src_file — TDD order violated"
            echo "  (Advisory only — strict enforcement requires code review)"
        fi
    fi
done
echo "✓ TDD order check complete"

echo ""
echo "============================================"
echo "  All gates passed! ✓"
echo "============================================"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

---

## Node.js / TypeScript (eslint + tsc + vitest)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[GATE 1/3] Checking architecture purity..."
DOMAIN_INFRA=$(grep -rn "from.*infrastructure\|from.*config\|require.*infrastructure\|require.*config" src/domain/ 2>/dev/null || true)
if [ -n "$DOMAIN_INFRA" ]; then
    echo "FAIL: Law 4 violated — domain/ imports infrastructure/ or config/:"
    echo "$DOMAIN_INFRA"
    exit 1
fi
echo "✓ Law 4 purity passed"

echo "[GATE 2/3] Running ESLint..."
npx eslint src/

echo "[GATE 2/3] Running TypeScript compiler..."
npx tsc --noEmit

echo "[GATE 2/3] Running tests with coverage..."
npx vitest run --coverage

echo "[GATE 3/3] Checking TDD commit order..."
for test_file in $(find tests -name "*.test.ts" -o -name "*.spec.ts" 2>/dev/null); do
    src_file=$(echo "$test_file" | sed 's|tests/||;s|\.test\.|.|;s|\.spec\.|.|')

    test_first=$(git log --follow --format="%ct" -- "$test_file" | tail -1)
    src_first=$(git log --follow --format="%ct" -- "$src_file" | tail -1)

    if [ -n "$test_first" ] && [ -n "$src_first" ]; then
        if [ "$test_first" -gt "$src_first" ]; then
            echo "WARN: $test_file committed after $src_file"
        fi
    fi
done
echo "✓ TDD order check complete"

echo "============================================"
echo "  All gates passed! ✓"
echo "============================================"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

---

## Go (golangci-lint + go test)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[GATE 1/3] Checking architecture purity..."
DOMAIN_INFRA=$(grep -rn '"infrastructure/"\|"config/"' domain/ 2>/dev/null || true)
if [ -n "$DOMAIN_INFRA" ]; then
    echo "FAIL: Law 4 violated — domain/ imports infrastructure/ or config/:"
    echo "$DOMAIN_INFRA"
    exit 1
fi
echo "✓ Law 4 purity passed"

echo "[GATE 2/3] Running golangci-lint..."
golangci-lint run ./...

echo "[GATE 2/3] Running tests with coverage..."
go test ./... -coverprofile=coverage.out
go tool cover -func=coverage.out | tail -1

echo "============================================"
echo "  All gates passed! ✓"
echo "============================================"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

---

## Rust (cargo clippy + cargo test)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[GATE 1/3] Checking architecture purity..."
DOMAIN_INFRA=$(grep -rn 'use.*infrastructure\|use.*config' src/domain/ 2>/dev/null || true)
if [ -n "$DOMAIN_INFRA" ]; then
    echo "FAIL: Law 4 violated — domain/ imports infrastructure/ or config/:"
    echo "$DOMAIN_INFRA"
    exit 1
fi
echo "✓ Law 4 purity passed"

echo "[GATE 2/3] Running clippy..."
cargo clippy -- -D warnings

echo "[GATE 2/3] Running tests..."
cargo test

echo "============================================"
echo "  All gates passed! ✓"
echo "============================================"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

---

## Minimal (any language, purity + lint/test)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[GATE 1/3] Checking architecture purity (Law 4)..."
DOMAIN_INFRA=$(grep -rn "{INFRA_IMPORT_PATTERN}" domain/ 2>/dev/null || true)
if [ -n "$DOMAIN_INFRA" ]; then
    echo "FAIL: Law 4 violated — domain/ imports infrastructure/ or config/:"
    echo "$DOMAIN_INFRA"
    exit 1
fi
echo "✓ Law 4 purity passed"

echo "[GATE 2/3] Running linter..."
{LINT_COMMAND}

echo "[GATE 2/3] Running tests..."
{TEST_COMMAND}

echo "============================================"
echo "  All gates passed! ✓"
echo "============================================"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

---

## Implementation Notes

### Gate 1: Architecture Purity (Law 4)
Fully automatic. If `domain/` imports `infrastructure/` or `config/`, script exits with code 1. Prevents the Law 4 violation found in url-shortener v1.

### Gate 2: Standard Checks
Lint → type-check → test. Standard quality gates.

### Gate 3: TDD Order
Advisory only (warn, don't fail). Git log analysis for TDD compliance is imprecise:
- `git log --follow` on many files is slow
- A commit might touch both test and source simultaneously
- The actual TDD workflow (write failing test → RED → write impl → GREEN) happens within a working session, not necessarily across commits

Treat TDD order as a **code review concern**, not an automated gate. Constitution Article II self-check is more reliable than git log analysis.
