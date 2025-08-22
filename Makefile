APP?=api
GO?=go

.PHONY: tidy run test lint gen gqlgen

tidy:
	$(GO) mod tidy

run:
	CONFIG_FILE=./config/config.example.yaml $(GO) run ./cmd/$(APP)

test:
	$(GO) test ./... -count=1

gqlgen:
	$(GO) run github.com/99designs/gqlgen generate

lint:
	$(GO) vet ./... && golangci-lint run

docker-up:
	docker compose -f deployments/docker/docker-compose.dev.yml up -d
