pkgname="jackett"
pkgver="0.25.84"
pkgrel="1"
pkgdesc="API Support for your favorite torrent trackers"
arch=("amd64")
maintainer="Niamot <58494481+niam0t@users.noreply.github.com>"
homepage="https://github.com/Jackett/Jackett"
license=("GPL-2.0-only")
repology=("project: jackett")

external_connection=true

source=("https://github.com/Jackett/Jackett/archive/refs/tags/v${pkgver}.tar.gz")
sha256sums=("5acac24bc7d4775238a16dea275388753ecacb43e0cb3533d319a6fe20c66c0b")

makedepends=("dotnet-sdk-10.0")
depends=("libicu-dev" "libssl-dev")

prepare() {
  export DOTNET_CLI_TELEMETRY_OPTOUT=1
}

build() {
  cd "${srcdir}/Jackett-${pkgver}/src"
  dotnet publish Jackett.Server \
    --framework net10.0 \
    --runtime linux-x64 \
    --self-contained true \
    --configuration Release \
    --output "${srcdir}/jackett-publish"
}

package() {
  mkdir -p "${pkgdir}/opt/jackett"
  cp -r "${srcdir}/jackett-publish/"* "${pkgdir}/opt/jackett/"

  mkdir -p "${pkgdir}/usr/bin"
  ln -s "/opt/jackett/jackett" "${pkgdir}/usr/bin/jackett"

  install -Dm644 /dev/stdin "${pkgdir}/lib/systemd/system/jackett.service" << EOF
[Unit]
Description=Jackett - API Support for your favorite torrent trackers
After=network.target

[Service]
Type=simple
User=jackett
Group=jackett
WorkingDirectory=/opt/jackett
ExecStart=/opt/jackett/jackett --NoRestart
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF
}

post_install() {
  if ! id -u jackett > /dev/null 2>&1; then
    useradd -r -s /usr/sbin/nologin -d /opt/jackett jackett
  fi
  chown -R jackett:jackett /opt/jackett

  if [[ -d /run/systemd/system ]]; then
    systemctl daemon-reload
    systemctl enable --now jackett
  fi
}

pre_remove() {
  if [[ -d /run/systemd/system ]]; then
    systemctl stop jackett 2> /dev/null || true
    systemctl disable jackett 2> /dev/null || true
  fi
}

post_remove() {
  if id -u jackett > /dev/null 2>&1; then
    userdel jackett 2> /dev/null || true
  fi
}
