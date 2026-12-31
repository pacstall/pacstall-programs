pkgname="geekbenchai-bin"
gives="geekbenchai"
pkgver="1.9.0"
source=("@${pkgname}~${pkgver}::https://cdn.geekbench.com/GeekbenchAI-${pkgver}-Linux.tar.gz")
pkgdesc="Cross-platform benchmark that evaluates AI workload performance"
arch=('amd64')
sha256sums=("d6f8b52e01c7443a9697319c04811ce53bf4ef8a9af9b6a2e97adb50e7c22114")
maintainer=("Christian F. Brinkmann <christian.brinkmann09@gmail.com>")

package() {
  cd "${pkgname}~${pkgver}"
  install -Dm755 "banff" -t "${pkgdir}/opt/${gives}/"
  install -Dm755 "banff_avx2" -t "${pkgdir}/opt/${gives}/"
  install -Dm755 "banff_x86_64" -t "${pkgdir}/opt/${gives}/"
  install -Dm644 "banff.plar" -t "${pkgdir}/opt/${gives}/"
  install -Dm644 "banff-workload.plar" -t "${pkgdir}/opt/${gives}/"

  for lib in ./*.so*; do
    install -Dm755 "${lib}" -t "${pkgdir}/opt/${gives}/"
  done

  install -Dm755 /dev/stdin "${pkgdir}/usr/bin/${gives}" << EOF
#!/bin/sh
export LD_LIBRARY_PATH="/opt/${gives}:${LD_LIBRARY_PATH}"
exec "/opt/${gives}/banff" "$@"
EOF
}
