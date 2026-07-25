# Exemplo de Dockerfile endurecido (hardened)
# - imagem base minima e fixada por versao
# - usuario nao-root
# - sem cache/artefatos desnecessarios

FROM node:20.15-alpine AS base

# Cria usuario sem privilegios
RUN addgroup -S app && adduser -S app -G app

WORKDIR /app

# Instala apenas dependencias de producao
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY --chown=app:app . .

# Remove ferramentas desnecessarias e reduz superficie
USER app

# Nao rode como root; exponha somente o necessario
EXPOSE 3000

# Healthcheck ajuda orquestradores a detectar falhas
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost:3000/health || exit 1

CMD ["node", "dist/main.js"]
