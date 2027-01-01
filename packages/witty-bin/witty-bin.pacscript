pkgname="witty-bin"
gives="witty"
pkgver="0.0.15"
pkgdesc="Fast, native, GPU-accelerated cross-platform terminal emulator written in V"
arch=('amd64' 'arm64')
url='https://github.com/witty-terminal/witty'
license=('MIT')
depends=('libglib2.0-0 | libglib2.0-0t64' 'libgl1' 'libegl1' 'libwayland-client0' 'libxkbcommon0' 'libx11-6' 'libxi6' 'libxcursor1' 'libxrandr2' 'libstdc++6' 'libgcc-s1')
incompatible=('ubuntu:jammy' 'debian:bookworm')
source=("LICENSE-${pkgver}::https://raw.githubusercontent.com/witty-terminal/witty/${pkgver}/LICENSE")
source_amd64=("${url}/releases/download/${pkgver}/witty-linux-x86_64.tar.gz")
source_arm64=("${url}/releases/download/${pkgver}/witty-linux-aarch64.tar.gz")
sha256sums=('c5110179be0ecc8dd083838f4f606e479d5e214f44397c6d2223b742ec796c09')
sha256sums_amd64=('441e8351fecd7a97477ddd39b8e7f091dda217a7dbba5fd316b32037573975a0')
sha256sums_arm64=('2c9cffef07a4193cbef1629694406207589a24686a5d7694de1bad02d715cc10')
maintainer=("Ulises Jeremias <ulisescf.24@gmail.com>")

package() {
  install -Dm755 "${srcdir}/witty/bin/witty" "${pkgdir}/usr/bin/witty"
  install -Dm755 "${srcdir}/witty/bin/wittyclient" "${pkgdir}/usr/bin/wittyclient"
  mkdir -p "${pkgdir}/usr/lib" "${pkgdir}/usr/include" "${pkgdir}/usr/share"
  cp -a --no-preserve=ownership "${srcdir}/witty/lib/"* "${pkgdir}/usr/lib/"
  cp -a --no-preserve=ownership "${srcdir}/witty/include/"* "${pkgdir}/usr/include/"
  cp -a --no-preserve=ownership "${srcdir}/witty/share/"* "${pkgdir}/usr/share/"
  install -Dm644 "${srcdir}/LICENSE-${pkgver}" "${pkgdir}/usr/share/licenses/${gives}/LICENSE"
}
