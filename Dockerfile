FROM golang:1.25-alpine AS build
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY . .
RUN go build -o auth .

FROM alpine:3.20
WORKDIR /app
COPY --from=build /app/auth /app/auth
ENTRYPOINT ["/app/auth"]
