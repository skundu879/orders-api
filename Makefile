.PHONY: run build test tidy fmt vet check clean
run:
	go run ./cmd/api
build:
	go build -o bin/api ./cmd/api
test:
	go test ./...
tidy:
	go mod tidy
fmt:
	gofmt -w .
vet:
	go vet ./...
check: fmt vet test
clean:
	rm -rf bin