FROM alpine:3.25.0

LABEL org.opencontainers.image.authors="vistalba"

RUN apk upgrade --no-cache && apk add --no-cache iperf3

ENTRYPOINT ["iperf3", "-s"]
