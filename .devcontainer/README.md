# Dev container

Ubuntu container with Node.js, Claude Code and the dependencies of `tools/md_to_pdf.sh` (headless Chrome, Marked, Mermaid). These instructions are for macOS with [Colima](https://github.com/abiosoft/colima) as the Docker runtime.

## Set up Colima (once)

1. Install Colima, the Docker CLI and Buildx with [Homebrew](https://brew.sh):

   ```sh
   brew install colima docker docker-buildx
   ```

2. Start Colima. The default VM is small, so give it more resources (adjust to your machine):

   ```sh
   colima start --cpu 4 --memory 8
   ```

3. Link Colima's socket to the path where IDEs expect Docker Desktop's socket:

   ```sh
   mkdir -p ~/.docker/run
   ln -sf "$HOME/.colima/default/docker.sock" "$HOME/.docker/run/docker.sock"
   ```

   If the link does not work, check the actual socket path with `colima status`.

4. Register Buildx as a Docker CLI plugin, since Homebrew does not do this itself:

   ```sh
   mkdir -p ~/.docker/cli-plugins
   ln -sfn "$(brew --prefix)/opt/docker-buildx/bin/docker-buildx" ~/.docker/cli-plugins/docker-buildx
   ```

5. Check the setup:

   ```sh
   docker info
   docker buildx version
   ```

If Docker Desktop is also installed, steps 3 and 4 replace its links. After a reboot, run `colima start` again; it keeps the settings.

## Use the container

Clone the repository below your home directory, because Colima only shares that with the VM by default. Then open the project in the container:

- **JetBrains IDEs**: open `.devcontainer/devcontainer.json` and create the dev container from the icon in the gutter.
- **VS Code**: install the Dev Containers extension and run `Dev Containers: Reopen in Container`.

The first start takes longer because it builds the image and runs `post-create.sh`. After changing files in `.devcontainer/`, rebuild the container.

`.git` is mounted read-only in the container, so commit, pull and switch branches on the host.
