BIN_DIR:=bin
WATCH_SRCS:=$(wildcard acme/Watch/*.go)
ACMEGO_SRCS:=$(wildcard acme/acmego/*.go)

all: ${BIN_DIR}/Watch ${BIN_DIR}/acmego

${BIN_DIR}/Watch: ${WATCH_SRCS}
	go build -o $@ ./acme/Watch

${BIN_DIR}/acmego: ${ACMEGO_SRCS}
	go build -o $@ ./acme/acmego
