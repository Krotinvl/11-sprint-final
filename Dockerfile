FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1

WORKDIR usr/srs/app

COPY go.mod go.sum *.go *.db ./

RUN go mod tidy

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /11_final

CMD ["/11_final"]
