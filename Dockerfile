FROM node:20-alpine

# Komuta security gate blocks CRITICAL CVEs shipped inside npm's bundled tree:
#   CVE-2026-137199 cross-spawn 7.0.3
#   CVE-2026-59873  tar 6.2.1
# This app has zero runtime dependencies, so npm/npx/corepack are dead weight.
RUN rm -rf /usr/local/lib/node_modules/npm \
           /usr/local/lib/node_modules/corepack \
           /usr/local/bin/npm \
           /usr/local/bin/npx \
           /usr/local/bin/corepack \
    && mkdir -p /app

WORKDIR /app
COPY server.js package.json ./

ENV NODE_ENV=production \
    PORT=80
EXPOSE 80

CMD ["node", "server.js"]

