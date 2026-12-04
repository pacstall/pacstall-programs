pkgname="distrobox"
arch=("any")
pkgver="1.8.2.6"
pkgdesc="Use any linux distribution inside your terminal"
repology=("project: distrobox")
source=("@${pkgname}~${pkgver}::https://github.com/89luca89/distrobox/archive/refs/tags/${pkgver}.tar.gz")
sha256sums=("693c85f44720f9c2be8691141eaa1dc2773ee37e63ae02fff8b838dcf54c413e")
maintainer=("Marie Piontek <marie@kaifa.ch>")
gives="${pkgname}"
breaks=("${pkgname}" "${pkgname}-deb" "${pkgname}-app" "${pkgname}-git")
optdepends=(
  "docker.io: enable docker usage"
  "podman: enable podman usage"
)

package() {
  cd "${pkgname}~${pkgver}"
  mkdir -p "${pkgdir}/usr"
  ./install --prefix "${pkgdir}/usr" --version "${pkgver}"
}
