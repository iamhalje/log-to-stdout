FROM docker.io/library/busybox:1.37.0-musl@sha256:19b646668802469d968a05342a601e78da4322a414a7c09b1c9ee25165042138 AS busybox

FROM scratch

COPY --from=busybox /bin/sh /bin/sh
COPY --from=busybox /bin/tail /usr/bin/tail

COPY log-to-stdout /usr/local/bin/log-to-stdout
ENTRYPOINT ["/bin/sh", "/usr/local/bin/log-to-stdout"]
