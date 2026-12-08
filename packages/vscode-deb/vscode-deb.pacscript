pkgname="vscode-deb"
arch=("amd64" "arm64" "armhf")
gives="code"
pkgver="1.149.0"
url='https://code.visualstudio.com/'
pkgdesc="lightweight but powerful source code editor"
repology=("project: vscode")
makedepends=("gpg")
maintainer=("Tobias Heinlein <niontrix@mailbox.org>" "Diegiwg <diegiwg@gmail.com>")

source_amd64=("vscode-amd64.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-x64/stable")
source_arm64=("vscode-arm64.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-arm64/stable")
source_armhf=("vscode-armhf.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-armhf/stable")
sha256sums_amd64=("8a0c1d93050d34d35efee5814ac69b55f14ff175f5f05ebfde448850b0f3ad72")
sha256sums_arm64=("f17218b7b90e88deabddf283e3969cc26c7d43e75a6e2bfb711adbc88e643e99")
sha256sums_armhf=("04929c5ccae3b36e62b21d10776bafcf6754b4a20744666ef8e4c6a85f3e6fd8")
