FROM registry.fedoraproject.org/fedora-minimal:43

COPY dnf.conf /etc/dnf/dnf.conf

RUN dnf in -y --nogpgcheck --repo=terra terra-gpg-keys && \
    dnf up -y && \
    dnf swap -y systemd-standalone-sysusers systemd && \
    dnf in -y terra-mock-configs terra-cli-tools terra-cabal-freeze subatomic-cli anda{,-srpm-macros} terra-appstream-helper mock-scm \
        gh wget less podman fuse-overlayfs dnf5-plugins util-linux-script lld mold sudo terra-sccache jq cargo4rpm oglyad meson @buildsys-build nosync && \
    dnf clean packages dbcache
