# Builder Image
FROM golang:1.24 AS builder

WORKDIR /notifeed
COPY . .
RUN go mod download
RUN go build -v -o ./bin/ .

# Distribution Image
FROM alpine:latest

RUN apk add --no-cache libc6-compat

COPY --from=builder /notifeed/bin/notifeed /usr/bin/notifeed

WORKDIR /notifeed

EXPOSE 5656

ENTRYPOINT ["/usr/bin/notifeed"]
