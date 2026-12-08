pkgname="starship-bin"
gives="starship"
pkgver="1.27.0"
url='https://github.com/starship/starship'
source_amd64=("${url}/releases/download/v${pkgver}/starship-x86_64-unknown-linux-musl.tar.gz")
source_arm64=("${url}/releases/download/v${pkgver}/starship-aarch64-unknown-linux-musl.tar.gz")
source_i686=("${url}/releases/download/v${pkgver}/starship-i686-unknown-linux-musl.tar.gz")
pkgdesc="The minimal, blazing-fast, and infinitely customizable prompt for any shell"
sha256sums_arm64=("670558b7ba500bb1fc1d20cdfcf74614b24d65c8f5c58a17222e9a26d2bba67f")
sha256sums_amd64=("10c8eb4cb3b761d9bf59ea828444c2dab36c900b7d69a69e08814b286969df89")
sha256sums_i686=("0f31f8ce183bc7cc347c7fdf0e6d9d198891bd5061c07327487f22a588514093")
arch=('amd64' 'arm64')
breaks=("${gives}" "${gives}-deb" "${gives}-app" "${gives}-git")
repology=("project: ${gives}")
maintainer=("charitarthchugh <37895518+charitarthchugh@users.noreply.github.com>")

package() {
  install -Dm755 "${gives}" -t "${pkgdir}/usr/bin"
}
