ARG BUILD_FROM=ghcr.io/home-assistant/base:latest
FROM $BUILD_FROM

RUN apk add --no-cache git go

# Configure Go
ENV GOROOT /usr/lib/go
ENV GOPATH /go
ENV PATH /go/bin:$PATH

RUN mkdir -p ${GOPATH}/src ${GOPATH}/bin


# Python 3 HTTP Server serves the current working dir
# So let's set it to our add-on persistent data directory.

WORKDIR /data

WORKDIR ${GOPATH}/src

RUN git clone https://github.com/wiebew/dyndns-transip.git

WORKDIR dyndns-transip

RUN go install 

RUN go build

RUN echo "0 2 * * * /bin/bash /cronjob.sh" >> /var/spool/cron/crontabs/root

WORKDIR /data


COPY prepare.sh /
RUN chmod a+x /prepare.sh

COPY cronjob.sh /
RUN chmod a+x /cronjob.sh

CMD /prepare.sh && crond -f 