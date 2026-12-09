
FROM node:24-bookworm-slim

ENV DSH_HOME=/home/node/.dsh
ENV HOME=/home/node
ENV NODE_ENV=production

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    curl \
    bash \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g @deepseek-ai/dsh

RUN mkdir -p /home/node/.dsh /workspace \
    && chown -R node:node /home/node /workspace

WORKDIR /workspace

COPY --chmod=755 start.sh /usr/local/bin/start.sh

USER node

EXPOSE 3080

ENTRYPOINT ["/bin/bash", "/usr/local/bin/start.sh"]
