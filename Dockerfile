FROM golang:alpine AS builder
WORKDIR /
RUN apk add --no-cache figlet
COPY clock.go .
RUN go build clock.go
CMD ["/clock"]