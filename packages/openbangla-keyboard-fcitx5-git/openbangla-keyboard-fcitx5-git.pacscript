pkgname="openbangla-keyboard-fcitx5-git"
pkgver="3.0.0.r20261211"
pkgrel="1"
pkgdesc="Bengali input method for Fcitx5"
url="https://github.com/OpenBangla/OpenBangla-Keyboard"
maintainer=("Niamot <58494481+niam0t@users.noreply.github.com>")
arch=("amd64")
license=("GPL-3.0-or-later")
conflicts=("openbangla-keyboard")
replaces=("openbangla-keyboard")
incompatible=("ubuntu:jammy" "ubuntu:noble" "debian:bullseye" "debian:bookworm")
external_connection=true
source=(
  "git+https://github.com/OpenBangla/OpenBangla-Keyboard#branch=develop"
  "legacy-layout-path.patch"
)
sha256sums=(
  "SKIP"
  "32c3df3f8c93a88f6f74051b98abefc691b022336ed36be52d5be34b92ae9319"
)
makedepends=(
  "build-essential"
  "cargo"
  "cmake>=3.29"
  "git"
  "libfcitx5core-dev"
  "libqt5svg5-dev"
  "libzstd-dev"
  "ninja-build"
  "pkg-config"
  "patch"
  "qtbase5-dev"
  "qtbase5-dev-tools"
  "rustc"
)
depends=(
  "fcitx5"
  "libfcitx5core7"
  "libqt5core5t64"
  "libqt5gui5t64"
  "libqt5network5t64"
  "libqt5widgets5t64"
  "libqt5svg5"
  "libzstd1"
)

prepare() {
  cd "${srcdir}/OpenBangla-Keyboard"
  git submodule update --init --recursive
  patch -Np1 -i "${srcdir}/legacy-layout-path.patch"
}

build() {
  cd "${srcdir}/OpenBangla-Keyboard"
  cmake -S . -B build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DENABLE_FCITX=ON
  cmake --build build --parallel "${NCPU}"
}

package() {
  cd "${srcdir}/OpenBangla-Keyboard"
  DESTDIR="${pkgdir}" cmake --install build
  install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
  install -Dm644 README.adoc "${pkgdir}/usr/share/doc/${pkgname}/README.adoc"
}
