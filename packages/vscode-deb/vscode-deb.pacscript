pkgname="vscode-deb"
arch=("amd64" "arm64")
gives="code"
pkgver="1.151.1"
url='https://code.visualstudio.com/'
pkgdesc="lightweight but powerful source code editor"
repology=("project: vscode")
makedepends=("gpg")
maintainer=("Tobias Heinlein <niontrix@mailbox.org>" "Diegiwg <diegiwg@gmail.com>")

source_amd64=("vscode-amd64.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-x64/stable")
source_arm64=("vscode-arm64.deb::https://update.code.visualstudio.com/${pkgver}/linux-deb-arm64/stable")
sha256sums_amd64=("a640c30d7111d6d0bddf9e8aa3ebec9a9a541a43d2299453eb75ad77123f7d93")
sha256sums_arm64=("16d0eb1e2c41cb04c049dfb140017bc4123321b2408388ef57f3ef1f384945ee")
