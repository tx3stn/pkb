FROM golang:1.27-alpine AS builder

WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download

COPY . .
ARG VERSION
RUN CGO_ENABLED=0 go build -ldflags "-X github.com/tx3stn/pkb/cmd.Version=${VERSION}" -o pkb

FROM ghcr.io/charmbracelet/vhs:v2.0.1

RUN apt-get -y install --no-install-recommends neovim xclip

COPY --from=builder /app/pkb /usr/bin/pkb
COPY .schema/pkb.json /root/.config/pkb/pkb.json
COPY .scripts/gifs/vault /notes

ENTRYPOINT ["/usr/bin/vhs"]
