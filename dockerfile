FROM alpine:latest

RUN apk update && apk add --no-cache nsd
RUN mkdir -p /etc/nsd/zones

copy ./nsd.conf /etc/nsd/nsd.conf

copy ./*.zone /etc/nsd/zones/

EXPOSE 53/tcp
EXPOSE 53/udp

CMD [ "nsd", "-d", "-c", "/etc/nsd/nsd.conf" ]

