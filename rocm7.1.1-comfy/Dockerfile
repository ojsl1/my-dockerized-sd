# Composable kernel compressed size: 8.93GB
FROM rocm/composable_kernel:ck_ub24.04_rocm7.1.1_amd-mainline

LABEL maintainer="Niinu <ojsl@protonmail.ch>"
LABEL description="ComfyUI + ROCm 7.1.1-amd-mainline"
LABEL url="https://github.com/ojsl1/my-dockerized-sd/"
LABEL created="2026.01.09"

# Only necessary for unsupported cards
ARG HSA_OVERRIDE_GFX_VERSION
ENV HSA_OVERRIDE_GFX_VERSION=$HSA_OVERRIDE_GFX_VERSION

# Install python3
RUN add-apt-repository ppa:deadsnakes/ppa \
    && apt-get update \
    && apt-get install -y --no-install-recommends python3.12 python3.12-venv \
    && rm -rf /var/lib/apt/lists/*

## "From ComfyUI README: some dependencies do not yet support python 3.13 so using 3.12 is recommended"
RUN update-alternatives --install /usr/local/bin/python python /usr/bin/python3.12 1

# --- ComfyUI setup ---
RUN mkdir /comfy
WORKDIR /comfy
RUN git clone https://github.com/comfyanonymous/ComfyUI.git
WORKDIR ComfyUI
RUN git checkout master

# Set up venv
ENV VIRTUAL_ENV=/comfy/ComfyUI/venv
RUN python3.12 -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

# Uninstall prepackaged
RUN pip3 uninstall -y torch torchvision torchaudio || true

# Install precompiled torch & torchvision from the official index
RUN pip3 install --pre torch torchvision torchaudio --index-url https://download.pytorch.org/whl/nightly/rocm7.1

# Install dependencies
RUN pip3 install -r requirements.txt

# Expose tcp port to the container
EXPOSE 8188/tcp

COPY ./launch-comfy.sh /comfy/ComfyUI/launch-comfy.sh
RUN chmod +x /comfy/ComfyUI/launch-comfy.sh

# --- Take ownership from root ---
RUN mkdir -p /comfy/ComfyUI/user/default/workflows \
  && chown -R 1000:1000 /comfy/

RUN mkdir -p /.cache/pip \
  && chown -R 1000:1000 /.cache

USER 1000:1000

ENTRYPOINT ["/comfy/ComfyUI/launch-comfy.sh"]
