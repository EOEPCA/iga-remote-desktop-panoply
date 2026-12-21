# iga-remote-desktop 1.4.0 is the first release with jovyan UID 1001.
ARG BASE_IMAGE=ghcr.io/eoepca/iga-remote-desktop:1.4.0
FROM ${BASE_IMAGE}

USER root

# Runtime user check: jovyan (UID 1001 / GID 100) comes from
# iga-remote-desktop. Fail early on a base image that still runs
# jovyan as UID 1000.
RUN set -eu; \
    id "${NB_USER}"; \
    test "${NB_UID}" = 1001; \
    test "$(id -u "${NB_USER}")" = 1001; \
    test "$(id -g "${NB_USER}")" = 100; \
    test -z "$(getent passwd 1000)"

ADD panoply.desktop /etc/xdg/autostart/panoply.desktop

### Install OpenJDK for Panoply ###
RUN apt-get update && \
    apt-get install -y openjdk-17-jre unzip && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

### Install Panoply ###
# The download page keeps only the current version:
# https://www.giss.nasa.gov/tools/panoply/download/
ARG PANOPLY_VERSION=5.10.5
RUN curl -fsSL --connect-timeout 30 --retry 5 --retry-delay 10 \
      -o /tmp/panoply.zip \
      https://www.giss.nasa.gov/tools/panoply/download/PanoplyJ-${PANOPLY_VERSION}.zip && \
    unzip -q /tmp/panoply.zip -d /opt && \
    mv /opt/Panoply*/ /opt/panoply && \
    rm /tmp/panoply.zip && \
    test -f /opt/panoply/jars/Panoply.jar

COPY panoply /usr/local/bin/panoply

RUN chmod +x /usr/local/bin/panoply

RUN chown -R $NB_UID:$NB_GID $HOME

USER $NB_USER
