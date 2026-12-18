pkgname="scrcpy-bin"
gives="scrcpy"
pkgver="5.0.1"
pkgdesc="Display and control your Android device"
maintainer=("aKqir24 <aKqir24@github.com>")
url='https://github.com/Genymobile/scrcpy'
arch=('amd64' 'arm64')
source_amd64=("@${pkgname}~${pkgver}::${url}/releases/download/v${pkgver}/${gives}-linux-x86_64-v${pkgver}.tar.gz")
source_arm64=("@${pkgname}~${pkgver}::${url}/releases/download/v${pkgver}/${gives}-linux-aarch64-v${pkgver}.tar.gz")
breaks=("${gives}" "${gives}-git" "${gives}-deb" "${gives}-app")
sha256sums_amd64=("9f969d30cc574816077edecda65719c1c70b0aee1df1ba5fa00779ac07b8fd6e")
sha256sums_arm64=("33611e51977a8289e2e124b220f727895181ef2eb9060e0987a4dc2db9cf0d6b")

package() {
  cd "${pkgname}~${pkgver}"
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
