pkgname="lazygit"
gives="lazygit"
arch=("amd64")
pkgver="0.67.0"
source=("@${pkgname}~${pkgver}::https://github.com/jesseduffield/lazygit/releases/download/v${pkgver}/lazygit_${pkgver}_linux_x86_64.tar.gz")
url='https://github.com/jesseduffield/lazygit'
repology=("project: lazygit")
pkgdesc="simple terminal UI for git commands"
maintainer=("Thomas Crha <thomas@9bitbyte.com>" "raik199x <raik199x@mail.ru>")
depends=("git")
sha256sums=("0347b058ceccd067f412e6db1a40217a4161fca53663183ffe34d0ac429a3f87")

package() {
  cd "${pkgname}~${pkgver}"
  install -Dm755 "lazygit" "${pkgdir}/usr/bin/lazygit"
}
# vim:set ft=sh ts=2 sw=2 et:
