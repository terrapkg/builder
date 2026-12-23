FROM registry.fedoraproject.org/fedora-minimal:rawhide

COPY dnf.conf /etc/dnf/dnf.conf

RUN sed -i 's/.fc%{fedora}/.fcrawhide/g' /usr/lib/rpm/macros.d/macros.dist && \
sed -i '/\[fedora\]\|\[updates\]/a enabled=0' /etc/dnf/dnf.conf && \
sed -iE '/^metadata_expire/d' /usr/share/dnf5/repos.d/fedora-rawhide.repo && \
cat /usr/share/dnf5/repos.d/fedora-rawhide.repo >> /etc/dnf/dnf.conf && \
dnf install -y --nogpgcheck --repo=terra terra-gpg-keys && \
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
