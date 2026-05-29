FROM alpine

RUN apk add --no-cache radvd

COPY radvd.conf /etc/radvd.conf

RUN mkdir -p /run/radvd

CMD ["radvd", "-n", "-d", "5"]
