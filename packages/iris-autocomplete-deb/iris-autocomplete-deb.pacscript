pkgname="iris-autocomplete-deb"
gives="iris"
pkgver="0.8.1"
url='https://github.com/versenilvis/IRIS'
pkgdesc="Shell auto-completion tool for your terminal"
repology=("project: ${gives}-autocomplete")
arch=('amd64' 'arm64')
license=("0BSD")
sha256sums_amd64=("ba6feb9c536a84829d41438ec3c9c69798cfbda90df0a8cd2ffae447932ef025")
sha256sums_arm64=("c1415bf596a05bb29ade49c4e2472a3776b6cf8d9ffdc7982d19dcbb38403ee2")
source_amd64=("${url}/releases/download/v${pkgver}/iris_linux_amd64.deb")
source_arm64=("${url}/releases/download/v${pkgver}/iris_linux_arm64.deb")
replaces=("fzf" "atuin" "zsh-autosuggestions" "bash-completion")

post_install() {
  iris setup
  iris config init
  iris theme init
}

# vim:set ft=sh ts=2 sw=2 et:
