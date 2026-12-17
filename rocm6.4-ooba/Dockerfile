# Composable kernel compressed size: 6.04GB
FROM ubuntu:22.04

LABEL maintainer="Niinu <ojsl@protonmail.ch>"
LABEL description="Wrapper Dockerfile for oobabooga/text-generation-webui + SillyTavern + ROCm 6.4"
LABEL url="https://github.com/ojsl1/my-dockerized-sd/"
LABEL created="2025.04.28"

ARG HSA_OVERRIDE_GFX_VERSION
ENV HSA_OVERRIDE_GFX_VERSION=$HSA_OVERRIDE_GFX_VERSION

# Disable apt region prompts
ARG DEBIAN_FRONTEND=noninteractive

RUN apt update -y && \
    apt install --no-install-recommends -y git vim build-essential python3-dev pip bash curl software-properties-common python3.10-full

RUN update-alternatives --install /usr/local/bin/python python /usr/bin/python3.10 1

ENV VIRTUAL_ENV=/venv
RUN python3.10 -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

RUN git clone -b main --single-branch https://github.com/oobabooga/text-generation-webui.git
WORKDIR text-generation-webui

RUN GPU_CHOICE=B LAUNCH_AFTER_INSTALL=FALSE INSTALL_EXTENSIONS=TRUE ./start_linux.sh --verbose
#COPY CMD_FLAGS.txt /home/app/text-generation-webui/
RUN echo '--listen' > CMD_FLAGS.txt
EXPOSE ${CONTAINER_PORT:-7860} ${CONTAINER_API_PORT:-5000} ${CONTAINER_API_STREAM_PORT:-5005}
# set umask to ensure group read / write at runtime
#CMD umask 0002 && export HOME=/home/app/text-generation-webui && ./start_linux.sh



#RUN python3 ./server.py --listen --listen-port 7860
