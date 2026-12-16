pkgname="amdgpu-top"
gives="amdgpu_top"
pkgver="0.11.5"
pkgdesc="Tool to display AMD GPU utilization and performance counters"
url='https://github.com/Umio-Yasuno/amdgpu_top'
arch=("amd64" "arm64")
depends=("libdrm2" "libdrm-amdgpu1")
makedepends=("libdrm-dev" "pkg-config")
pacdeps=("rust-bin")
license=("MIT")
maintainer=("Niamot <58494481+niam0t@users.noreply.github.com>")
source=("${url}/archive/v${pkgver}/amdgpu_top-${pkgver}.tar.gz")
sha256sums=("e511ed15a6e0f3ea72321dfc97145ffb85999b37b6b304e9795978945f3f04cd")
external_connection=true

build() {
  cd "${srcdir}/amdgpu_top-${pkgver}"
  cargo build -j"${NCPU}" --locked --release
}

package() {
  cd "${srcdir}/amdgpu_top-${pkgver}"

  install -Dm755 "target/release/amdgpu_top" "${pkgdir}/usr/bin/amdgpu_top"
  install -Dm644 "docs/amdgpu_top.1" "${pkgdir}/usr/share/man/man1/amdgpu_top.1"
  install -Dm644 "assets/amdgpu_top.desktop" "${pkgdir}/usr/share/applications/amdgpu_top.desktop"
  install -Dm644 "assets/io.github.umio_yasuno.amdgpu_top.metainfo.xml" \
    "${pkgdir}/usr/share/metainfo/io.github.umio_yasuno.amdgpu_top.metainfo.xml"
  install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
