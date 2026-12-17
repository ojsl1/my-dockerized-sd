# Composable kernel compressed size: 8.93GB
FROM rocm/composable_kernel:ck_ub24.04_rocm7.1.1_amd-mainline

LABEL maintainer="Niinu <ojsl@protonmail.ch>"
LABEL description="REFORGE + ROCm 7.1.1-amd-mainline"
LABEL url="https://github.com/ojsl1/my-dockerized-sd/"
LABEL created="2026.01.09"

# Only necessary for unsupported cards
ARG HSA_OVERRIDE_GFX_VERSION
ENV HSA_OVERRIDE_GFX_VERSION=$HSA_OVERRIDE_GFX_VERSION

# Hide iGPU, so it doesnt accidentally become the default device
ARG HIP_VISIBLE_DEVICES
ENV HIP_VISIBLE_DEVICES=$HIP_VISIBLE_DEVICES

# Fix gradio being a bitch about previews
#RUN mkdir /tmp/gradio

# Install python3
RUN add-apt-repository ppa:deadsnakes/ppa \
    && apt-get update \
    && apt-get install -y --no-install-recommends python3.12 python3.12-venv \
    && rm -rf /var/lib/apt/lists/*

## "From ComfyUI README: some dependencies do not yet support python 3.13 so using 3.12 is recommended"
RUN update-alternatives --install /usr/local/bin/python python /usr/bin/python3.12 1

# --- ReForge setup ---
RUN mkdir /reforge
WORKDIR /reforge
RUN git clone https://github.com/panchovix/stable-diffusion-webui-reforge.git
WORKDIR stable-diffusion-webui-reforge
RUN git checkout main

# Set up venv
ENV VIRTUAL_ENV=/reforge/stable-diffusion-webui-reforge/venv
RUN python3.12 -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

# Upgrade pip and wheel
RUN python3 -m pip install --upgrade pip wheel

# Uninstall prepackaged
RUN pip3 uninstall -y torch torchvision torchaudio

# Install precompiled torch & torchvision from the official index
RUN pip3 install --pre torch torchvision torchaudio --index-url https://download.pytorch.org/whl/nightly/rocm7.1

# Remove torch from stable-diffusion-webui requirements.txt
RUN sed '/torch/d' requirements_versions.txt
RUN pip3 install -r requirements_versions.txt

# Expose tcp port to the container
EXPOSE 7860/tcp

# Fix "Failed reading extension data from Git repository"
# Affected repositories: adetailer, auto-sd-paint-ext, sd-civitai-browser-plus,
# sd-extension-system-info, sd-masonry, sd-webui-controlnet, sd-webui-qrcode-toolkit,
# stable-diffusion-webui, stable-diffusion-webui-images-browser, stable-diffusion-webui-state
RUN git config --global --add safe.directory '*'

COPY ./launch-reforge.sh /reforge/stable-diffusion-webui-reforge/launch.sh
RUN chmod +x /reforge/stable-diffusion-webui-reforge/launch.sh
ENTRYPOINT ["/reforge/stable-diffusion-webui-reforge/launch.sh"]
