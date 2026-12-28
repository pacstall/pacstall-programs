pkgname="distrobox"
arch=("any")
pkgver="2.0.0"
pkgdesc="Use any linux distribution inside your terminal"
repology=("project: distrobox")
source=("@${pkgname}~${pkgver}::https://github.com/89luca89/distrobox/archive/refs/tags/${pkgver}.tar.gz")
sha256sums=("8961851ab75f760dd64486f474d192758922ba6087bc3abf57b6cc7e356fd75a")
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
