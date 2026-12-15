pkgname="autotouch-bin"
gives="autotouch"
pkgver="0.2.0"
pkgdesc="Official CLI for the Autotouch AI REST API"
url='https://www.autotouch.ai'
arch=('amd64')
license=('MIT')
maintainer=("Autotouch AI <engineering@autotouch.ai>")
repology=("project: autotouch")
source=("https://github.com/Autotouch-AI/autotouch-go/releases/download/v${pkgver}/autotouch_${pkgver}_linux_amd64.tar.gz")
sha256sums=("91ee9470114d5872cef57b0d0489032112ec910ac7f2226bdcb9f7c93e91a8b4")

package() {
  install -Dm755 "autotouch" -t "${pkgdir}/usr/bin/"
  install -Dm644 "LICENSE" -t "${pkgdir}/usr/share/licenses/${gives}/"
  install -Dm644 "README.md" -t "${pkgdir}/usr/share/doc/${gives}/"
}
