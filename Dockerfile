FROM hackinglab/alpine-base-hl:latest@sha256:cb19da6ac69c4d43068cb11b1d33b2d0831cf2f1bb833faf44565f2db5cc5aef
LABEL maintainer="Ivan Buetler <ivan.buetler@hacking-lab.com>"

# Add the files
ADD root /

WORKDIR /opt/app

RUN adduser -D flask && \
    chown -R flask:flask /opt/app && \
    \
    echo "**** install python ****" && \
    apk add --no-cache python3 py3-virtualenv && \
    \
    echo "**** create venv ****" && \
    python3 -m venv /opt/venv && \
    . /opt/venv/bin/activate && \
    pip install --upgrade pip==26.3 && \
    pip install -r /opt/app/requirements.txt -c /opt/app/constraints.txt

ENV PATH="/opt/venv/bin:$PATH"

EXPOSE 8080
