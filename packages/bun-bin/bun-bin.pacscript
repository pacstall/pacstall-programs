pkgname="bun-bin"
gives="bun"
pkgver="1.5.0"
arch=("amd64" "arm64")
maintainer=("Christian F. Brinkmann <christian.brinkmann09@gmail.com>")
pkgdesc="Incredibly fast JavaScript and TypeScript runtime, bundler, test runner, and package manager"
url='https://bun.sh'
license=("MIT")
repology=("project: bun")
breaks=("${gives}")
replaces=("${gives}")
depends=("unzip")
source_amd64=("https://github.com/oven-sh/bun/releases/download/bun-v${pkgver}/bun-linux-x64.zip")
sha256sums_amd64=("a88270d43012c3dd0bf41f1977af753851c383b179c889ae1dba822c43533b8e")
source_arm64=("https://github.com/oven-sh/bun/releases/download/bun-v${pkgver}/bun-linux-aarch64.zip")
sha256sums_arm64=("24f0230bcb70747cf48920197a22ba4e057d67636381a3a764b6a77f7062f159")

package() {
  install -Dm755 "${srcdir}"/bun-linux-*/bun "${pkgdir}/usr/bin/bun"
  ln -sf "/usr/bin/bun" "${pkgdir}/usr/bin/bunx"
}
