pkgname="actionlint-bin"
gives="actionlint"
pkgver="1.7.12"
pkgdesc="Static checker for GitHub Actions workflow files"
url="https://github.com/rhysd/actionlint"
license=("MIT")
repology=("project: actionlint")
arch=("amd64" "arm64")
source_amd64=("${url}/releases/download/v${pkgver}/actionlint_${pkgver}_linux_amd64.tar.gz")
source_arm64=("${url}/releases/download/v${pkgver}/actionlint_${pkgver}_linux_arm64.tar.gz")
sha256sums_amd64=("8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8")
sha256sums_arm64=("325e971b6ba9bfa504672e29be93c24981eeb1c07576d730e9f7c8805afff0c6")
maintainer=("Niamot <58494481+niam0t@users.noreply.github.com>")

package() {
  install -Dm755 "${gives}" "${pkgdir}/usr/bin/${gives}"
  install -Dm644 "LICENSE.txt" -t "${pkgdir}/usr/share/licenses/${gives}"
  install -Dm644 "README.md" -t "${pkgdir}/usr/share/doc/${gives}"
  install -Dm644 "man/${gives}.1" -t "${pkgdir}/usr/share/man/man1"
}
