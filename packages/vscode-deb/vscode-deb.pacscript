pkgname="vscode-deb"
arch=("amd64" "arm64" "armhf")
gives="code"
pkgver="1.150.0"
url='https://code.visualstudio.com/'
pkgdesc="lightweight but powerful source code editor"
repology=("project: vscode")
makedepends=("gpg")
maintainer=("Tobias Heinlein <niontrix@mailbox.org>" "Diegiwg <diegiwg@gmail.com>")

source_amd64=("vscode-amd64.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-x64/stable")
source_arm64=("vscode-arm64.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-arm64/stable")
source_armhf=("vscode-armhf.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-armhf/stable")
sha256sums_amd64=("62f0f3444fd6da00b5cbb5112e35c32d974913be7d19aa9c3b42eafc20dd706e")
sha256sums_arm64=("1993b01db5776d0bdfa79244ff74debd0328fa37ce0f99260bc58532a74825a3")
sha256sums_armhf=("512bba5736d06a630f52b966c1474b6d554b12938f4cfbb2bb9fe73150786076")
