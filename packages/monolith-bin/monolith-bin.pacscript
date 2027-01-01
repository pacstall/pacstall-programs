pkgname="monolith-cli-bin"
gives="monolith"
pkgver="2.12.0"
pkgdesc="CLI tool and library for saving complete web pages as a single HTML file"
arch=('amd64' 'arm64')
url='https://github.com/Y2Z/monolith'
maintainer=("aKqir24 <aKqir24@github.com>")
source_amd64=("${gives}::${url}/releases/download/v${pkgver}/${gives}-cli-linux-x86_64")
source_arm64=("${gives}::${url}/releases/download/v${pkgver}/${gives}-cli-linux-aarch64")
replaces=("${gives}")
sha256sums_amd64=("5d6db497e19b51db0c95362b41c966d2e4b18ecd415795f7ac2d324fd5adbcf6")
sha256sums_arm64=("1933940d489c730e8a665dd81681bc6f3f4f3c6265dc3b3066765503626d0389")

package() {

  # Install binary
  install -Dm755 "${srcdir}/${gives}" "${pkgdir}/usr/bin/${gives}"
}
