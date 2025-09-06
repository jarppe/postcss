FROM debian:13-slim AS bun

ARG TARGETARCH
ENV LANG=C.UTF-8
ENV BUN_INSTALL=/root/.bun
WORKDIR /app

RUN \
  apt update                                                                       && \
  apt install -y                                                                   \
    ca-certificates                                                                \
    curl                                                                           \
    unzip                                                                          \
    jq                                                                             && \
  TINI_VERSION=$(curl -sSLf "https://api.github.com/repos/krallin/tini/releases/latest" | jq -r ".tag_name")   && \
  curl -sSLf "https://github.com/krallin/tini/releases/download/${TINI_VERSION}/tini-${TARGETARCH}"            \
    > /bin/tini                                                                                                && \
  chmod +x /bin/tini                                                               && \
  curl -fsSL https://bun.sh/install | bash                                         && \
  apt remove -y                                                                    \
    curl                                                                           \
    unzip                                                                          \
    jq                                                                             && \
  apt autoremove -y                                                                && \
  apt clean -y                                                                     && \
  rm -rf /var/lib/apt/lists/*                                                      && \
  rm -fr /usr/local/share/man                                                      && \
  /root/.bun/bin/bun --version

COPY \
  package.json postcss.config.js ./

RUN \
  /root/.bun/bin/bun install

ENTRYPOINT ["tini", "--", "/root/.bun/bin/bun"]
CMD ["run", "postcss:watch"]
