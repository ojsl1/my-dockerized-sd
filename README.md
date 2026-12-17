## Dockerized Stable Diffusion for AMD
- `docker-compose up <service>`

Forge uses `config.json` and `ui-config.json` to save settings (note they've been prone to become incompatible with newer forge/gradio versions).

#### Navigation:
- `docker cp <container_id>:/Forge/stable-diffusion-webui/config.json ./config.json`
- `docker exec -it rocm6.1 bash`

#### Info, logs
- `docker ps -a`
- `docker images`
- `docker logs -f rocm6.1`
- `docker inspect <container_id> | grep com.docker.compose`
- `du -hd1 /var/lib/docker/overlay2 | sort -h`

#### Cleanup
Remove all unused data (warning: start up important containers to exclude them!).
- `docker system prune -af`

Remove specific unused data:
- `docker container prune -a`
- `docker network prune -a`
- `docker image prune -a`
- `docker builder prune -a` (always uses the most space)
- `docker volume prune -a`

Remove image
- `docker rm <container_id>`
- `docker rmi <image>`

Images with `<none>:<none>` indicate orphans that can be safely removed with:
- `docker images -f "dangling=true"`
- `docker image prune`

#### Untested cleanup commands
- `docker rm -vf $(docker ps -aq)`
- `docker rmi -f $(docker images -aq)`
- `docker volume rm $(docker volume ls -qf dangling=true)`

#### Average sizes:
rocm7.1.1-comfy: ~115GB (-mainline)

#### Moving data to external drive
Since Docker Engine 29.0 (Nov 2025) docker now defaults to containerd instead of overlay2.
- Check with: `docker info | grep -E 'Server Version|Docker Root Dir|Storage Driver'`
- For Engine <29 images/layers mostly under /var/lib/docker
- For Engine ≥29 (if fresh install or image store enabled) images/layers under /var/lib/containerd

##### containerd
1. `sudo systemctl stop docker.socket docker containerd`
2. `sudo containerd config default | sudo tee /etc/containerd/config.toml >/dev/null`
3. Set near the top: `root = "/mnt/data/containerd`
4. Confirm `sudo containerd config dump | grep -E '^(root) ='`

##### overlay2
1. `sudo systemctl stop docker.socket docker containerd`
2. Create `/etc/docker/daemon.json`
```json
    {
    	"data-root": "/mnt/data/docker",
    	"features": {
    		"containerd-snapshotter": false
    	},
    	"storage-driver": "overlay2",
    }
```

#### Disable fancy buildkit log output
- `DOCKER_BUILDKIT=0` or `--progress=plain`.
