# Image for recording docs/demo.gif with VHS: VHS plus Node and the MCP Inspector CLI (see demo.tape).
FROM node:24.22.2-trixie-slim AS node
RUN npm install -g @modelcontextprotocol/inspector@2.14.0

FROM ghcr.io/charmbracelet/vhs:v0.12.1
RUN apt-get update \
    && apt-get install -y --no-install-recommends jq \
    && rm -rf /var/lib/apt/lists/*
COPY --from=node /usr/local/bin/ /usr/local/bin/
COPY --from=node /usr/local/lib/node_modules/ /usr/local/lib/node_modules/
COPY --chmod=755 perron.sh /usr/local/bin/perron
