# List available commands
default:
    @just --list

# Install Python dependencies
setup:
    uv sync --project python

# Run all tests
test: py go java cpp

# Run Python tests, e.g. `just py -k two_sum`
py *args:
    uv run --project python pytest python {{args}}

# Run Go tests, e.g. `just go -run TestTwoSum`
go *args:
    go -C go test ./... {{args}}

# Run Java tests, e.g. `just java -Dtest=MinStackTest`
java *args:
    mvn -ntp -f java/pom.xml test {{args}}

# Build C++ and run its tests, e.g. `just cpp -R two_sum`
cpp *args:
    cmake -S cpp -B cpp/build -G Ninja
    cmake --build cpp/build
    ctest --test-dir cpp/build --output-on-failure {{args}}

# Create a LeetCode stub with a test, e.g. `just new go 15 3sum`
new lang number slug:
    ./scripts/new.sh {{lang}} {{number}} {{slug}}
