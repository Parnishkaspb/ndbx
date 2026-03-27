FROM golang:1.23-alpine AS build

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY internal ./internal
COPY cmd ./cmd

RUN go build -o /bin/app ./cmd/app

FROM alpine:3.20

RUN adduser -D -u 10001 appuser
USER appuser

COPY --from=build /bin/app /bin/app

ENTRYPOINT ["/bin/app"]
