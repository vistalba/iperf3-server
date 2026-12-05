FROM alpine:3.24.4

LABEL org.opencontainers.image.authors="vistalba"

RUN apk upgrade --no-cache && apk add --no-cache iperf3

ENTRYPOINT ["iperf3", "-s"]
