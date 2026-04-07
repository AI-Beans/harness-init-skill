# Verify Script Templates

Language-specific templates for `.harness/verify.sh`. Make executable with `chmod +x .harness/verify.sh`.

---

## Python (uv + ruff + mypy + pytest)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[1/4] Running Ruff linter..."
ruff check .

echo "[2/4] Running MyPy type checker..."
mypy src/

echo "[3/4] Running tests with coverage..."
pytest tests/ -v --cov=src --cov-fail-under=80

echo "[4/4] All checks passed! ✓"

# Auto-commit (optional)
git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

## Node.js / TypeScript (eslint + tsc + vitest)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[1/4] Running ESLint..."
npx eslint src/

echo "[2/4] Running TypeScript compiler..."
npx tsc --noEmit

echo "[3/4] Running tests with coverage..."
npx vitest run --coverage

echo "[4/4] All checks passed! ✓"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

## Go (golangci-lint + go test)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[1/3] Running golangci-lint..."
golangci-lint run ./...

echo "[2/3] Running tests with coverage..."
go test ./... -coverprofile=coverage.out
go tool cover -func=coverage.out | tail -1

echo "[3/3] All checks passed! ✓"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

## Rust (cargo clippy + cargo test)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[1/3] Running clippy..."
cargo clippy -- -D warnings

echo "[2/3] Running tests..."
cargo test

echo "[3/3] All checks passed! ✓"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```

## Minimal (any language, lint/test only)

```bash
#!/bin/bash
set -e
echo "============================================"
echo "  Code Quality Verification Gate"
echo "============================================"

echo "[1/2] Running linter..."
{LINT_COMMAND}

echo "[2/2] Running tests..."
{TEST_COMMAND}

echo "All checks passed! ✓"

git add -A
git commit -m "chore: verified code quality" || echo "Nothing to commit"
```
