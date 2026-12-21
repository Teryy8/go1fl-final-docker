FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY *.go tracker.db ./

RUN go build -o /app/my_app .

CMD ["/app/my_app"]

