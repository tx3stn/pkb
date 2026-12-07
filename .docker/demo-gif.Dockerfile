FROM ghcr.io/charmbracelet/vhs:v2.0.0

RUN apt-get -y install --no-install-recommends neovim xclip

ENTRYPOINT ["/usr/bin/vhs"]
