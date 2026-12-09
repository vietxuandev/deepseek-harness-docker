
FROM node:24-bookworm-slim

ENV DSH_HOME=/home/node/.dsh
ENV HOME=/home/node
ENV NODE_ENV=production

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    curl \
    bash \
    xdg-user-dirs \
    && rm -rf /var/lib/apt/lists/*

# Install DeepSeek Harness
RUN npm install -g @deepseek-ai/dsh

# Create directories and configure XDG Documents
RUN mkdir -p \
    /home/node/.dsh \
    /home/node/.config \
    /home/node/Documents \
    /workspace \
    && printf 'XDG_DOCUMENTS_DIR="$HOME/Documents"\n' \
       > /home/node/.config/user-dirs.dirs \
    && chown -R node:node /home/node /workspace

WORKDIR /workspace

COPY --chmod=755 start.sh /usr/local/bin/start.sh

USER node

EXPOSE 3080

ENTRYPOINT ["/bin/bash", "/usr/local/bin/start.sh"]
