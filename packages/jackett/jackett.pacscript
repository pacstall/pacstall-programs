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
  install -d "${pkgdir}/opt/jackett"
  cp -a "${srcdir}/Jackett/." "${pkgdir}/opt/jackett/"

  install -d "${pkgdir}/usr/bin"
  ln -s "/opt/jackett/jackett" "${pkgdir}/usr/bin/jackett"
}

post_install() {
  fancy_message info "Start Jackett manually with: cd /opt/jackett && ./jackett"
  fancy_message info "Open http://127.0.0.1:9117 in your browser."
  fancy_message info "For optional systemd setup, follow Jackett's official Linux instructions:"
  fancy_message sub "https://github.com/Jackett/Jackett#linux-installation-amd-x64"
}
