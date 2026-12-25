pkgname="jackett"
pkgver="0.25.267"
pkgdesc="API Support for your favorite torrent trackers"
arch=("amd64")
maintainer=("Niamot <58494481+niam0t@users.noreply.github.com>")
url="https://github.com/Jackett/Jackett"
license=("GPL-2.0-only")
repology=("project: jackett")
depends=("libicu-dev" "libssl-dev")
source=("${url}/releases/download/v${pkgver}/Jackett.Binaries.LinuxAMDx64.tar.gz")
sha256sums=("9d3c1a368f7daf9e05da19cfd21d0a4bdcc2367c25bb279e21eca9e7ff040c73")

package() {
  mkdir -p "${pkgdir}/opt/jackett"
  cp -a "${srcdir}/Jackett/." "${pkgdir}/opt/jackett/"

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
Environment=DOTNET_EnableDiagnostics=0
ExecStart=/bin/sh /opt/jackett/jackett_launcher.sh
Restart=on-failure
RestartSec=5
TimeoutStopSec=30

[Install]
WantedBy=multi-user.target
EOF
}

post_install() {
  if ! id -u jackett > /dev/null 2>&1; then
    useradd -r -s /usr/sbin/nologin -d /opt/jackett jackett
  fi
  chown -R jackett:jackett /opt/jackett

  systemctl daemon-reload
  systemctl enable --now jackett.service
}

pre_remove() {
  systemctl stop jackett.service
  systemctl disable jackett.service
}

post_remove() {
  systemctl daemon-reload

  if id -u jackett > /dev/null 2>&1; then
    userdel jackett
  fi
}
