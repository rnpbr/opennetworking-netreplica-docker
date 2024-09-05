FROM python:3.9.13-alpine

LABEL version="0.6.1"

RUN curl -sL https://bootstrap.pypa.io/get-pip.py | python3.9 -
RUN pip install nrx==0.6.1


WORKDIR /nrx
COPY templates /nrx/templates/
RUN mkdir conf
RUN apk add --no-cache bash
RUN apk add --no-cache syslog-ng
CMD ["syslog-ng", "--foreground", "--no-caps"]
