FROM registry.fedoraproject.org/fedora-minimal:45

COPY dnf.conf /etc/dnf/dnf.conf

RUN dnf install -y --nogpgcheck --repo=terra terra-gpg-keys && \
dnf update -y --refresh && \
dnf swap -y systemd-standalone-sysusers systemd && \
dnf install -y \
anda \
anda-srpm-macros \
cargo4rpm \
dnf5-plugins \
fuse-overlayfs \
gh \
jq \
less \
lld \
meson \
mock-scm \
mold \
nosync \
oglyad \
podman \
rpmspecfmt \
subatomic-cli \
sudo \
terra-appstream-helper \
terra-cabal-freeze \
terra-cli-tools \
terra-mock-configs  \
wget \
@buildsys-build && \
dnf clean packages dbcache
