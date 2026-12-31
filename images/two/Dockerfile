# check=error=true
FROM ghcr.io/escarcelle/move-canary-one:dev
USER 0:0
RUN echo two >/two
USER 65532:65532
# Built once more, to try the publication while the registry forgets images.
