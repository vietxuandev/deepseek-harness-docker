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

HEALTHCHECK --interval=30s --timeout=5s --start-period=40s --retries=3 \
  CMD curl -s -o /dev/null --max-time 5 \
  "http://$(hostname -i | tr ' ' '\n' | grep -m1 -E '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$'):3080/" || exit 1

ENTRYPOINT ["/bin/bash", "/usr/local/bin/start.sh"]