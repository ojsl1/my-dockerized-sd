#!/bin/bash

# From ComfyUI README: "Might speed things up at the cost of a very slow initial run"
export PYTORCH_TUNABLEOP_ENABLED=1
export PYTORCH_TUNABLEOP_VERBOSE=1

# From ComfyUI README: "You can enable experimental memory-efficient-attention for RDNA3 with pytorch 2.5"
export TORCH_ROCM_AOTRITON_ENABLE_EXPERIMENTAL=1
exec python3 main.py --listen --use-pytorch-cross-attention

# DEBUG
#exec python3 -c 'import torch' 2> /dev/null && echo 'Success' || echo 'Failure'
#exec python3 -c 'import torch; print(torch.cuda.is_available())'
#exec python3 -m torch.utils.collect_env

# DEFAULT
#exec python3 main.py --listen
