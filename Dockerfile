FROM debian:stable-slim
ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update
RUN apt-get upgrade -y
RUN apt-get install -y --no-install-recommends python3-pip
RUN python3 -m pip install --no-cache-dir --break-system-packages --root-user-action=ignore jinja2-cli
RUN apt-get clean