FROM ghcr.io/typst/typst:0.15.0@sha256:b23ba03da5c085a2c8780bc9f2296db937abe1d0c75348cf2f8a9273199c3a14

USER root

RUN rm -f /bin/typst \
    && apk add --no-cache bash \
    && mkdir -p /work /logs/agent /logs/verifier /logs/artifacts

WORKDIR /work

ENTRYPOINT []
CMD ["sleep", "infinity"]

RUN chown -R typst:typst /work /logs
