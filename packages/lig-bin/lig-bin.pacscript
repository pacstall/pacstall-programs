pkgname="lig-bin"
gives="lig"
pkgver="1.4.6"
pkgdesc="IDE-style autocomplete for your terminal"
maintainer=("aKqir24 <aKqir24@github.com>")
url='https://github.com/KevenGoncalves/lig'
arch=('amd64' 'arm64')
source_amd64=("@${gives}-${pkgver}::${url}/releases/download/v${pkgver}/lig-${pkgver}-x86_64-unknown-linux-musl.tar.gz")
source_arm64=("@${gives}-${pkgver}::${url}/releases/download/v${pkgver}/lig-${pkgver}-aarch64-unknown-linux-musl.tar.gz")
breaks=("${gives}" "${gives}-git")
conflicts=("iris-autocomplete-deb" "iris-autocomplete")
sha256sums_amd64=("770c6c64745eead075ddde510b512c413c8fb1858055450e0bc9ed6434cd8951")
sha256sums_arm64=("0868331e309937cfa0f76267f2b9fa43578d9ec9027c46a7f115cf92fa3dec66")

package() {
  cd "${gives}-${pkgver}"
  # Install license
  install -Dm644 "LICENSE" -t "${pkgdir}/usr/share/licenses/${gives}"

  # Install doc
  install -Dm644 "README.md" -t "${pkgdir}/usr/share/doc/${gives}"

  # Install binary
  install -Dm755 "${gives}" "${pkgdir}/usr/bin/${gives}"
}

post_remove() {
  # Remove empty directories
  sudo rm -rf "/usr/share/licenses/${gives}"
  sudo rm -rf "/usr/share/doc/${gives}"
}

post_install() {
  lig install "$(basename ${SHELL})"
  lig doctor
}
