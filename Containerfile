FROM archlinux:latest

RUN pacman -Syu --noconfirm \
    && pacman -S --noconfirm --needed \
        bash \
        git \
        git-lfs \
        curl \
        gcc \
        wget \
        ripgrep \
        unzip \
        pipewire \
        neovim \
        tree-sitter-cli \
        file \
        ca-certificates \
    && useradd -m -s /bin/bash amgdev \
    && mkdir -p /home/amgdev/.config \
        /home/amgdev/.bin \
        /home/amgdev/.local/share/opencode \
        /home/amgdev/.config/opencode \
    && git clone https://github.com/amgdev9/devenv /home/amgdev/devenv \
    && cp -r /home/amgdev/devenv/nvim-code /home/amgdev/.config \
    && cp -r /home/amgdev/devenv/nvim-debugger /home/amgdev/.config \
    && cp -r /home/amgdev/devenv/opencode /home/amgdev/.config \
    && cp -f /home/amgdev/devenv/.bashrc /home/amgdev/.bashrc \
    && cp -f /home/amgdev/devenv/.inputrc /home/amgdev/.inputrc \
    && mv /home/amgdev/devenv/devenvs /root \
    && chown -R amgdev:amgdev /home/amgdev \
    && su - amgdev -c "\
        curl -fsSL https://opencode.ai/v2/install | bash && \
        git config --global user.name 'AMG' && \
        git config --global user.email 'andresmargar98@proton.me' && \
        git config --global push.autoSetupRemote true && \
        git config --global pull.rebase true && \
        git config --global init.defaultBranch main && \
        git config --global credential.helper store && \
        mkdir workspace"

COPY .git-credentials /home/amgdev/.git-credentials
COPY opencode-auth.json /home/amgdev/.local/share/opencode/auth.json

USER amgdev
WORKDIR /home/amgdev/workspace

CMD ["bash"]
