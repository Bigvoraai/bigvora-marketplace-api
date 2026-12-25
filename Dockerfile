FROM node:22-bookworm-slim

RUN apt-get update && apt-get install -y curl unzip ca-certificates git && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://bun.sh/install | bash
ENV PATH="/root/.bun/bin:${PATH}"

WORKDIR /app
COPY . .

ARG MERCUR_BACKEND_URL=https://bigvora-marketplace-api.onrender.com
ENV MERCUR_BACKEND_URL=${MERCUR_BACKEND_URL}
ENV VITE_MERCUR_BACKEND_URL=${MERCUR_BACKEND_URL}

RUN bun install --no-save
RUN cd packages/api && bun run codegen
RUN NODE_ENV=production bun run build

COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

EXPOSE 9000
CMD ["/app/start.sh"]
