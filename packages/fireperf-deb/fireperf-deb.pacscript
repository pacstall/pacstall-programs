pkgname="fireperf-deb"
gives="fireperf"
pkgver="0.4.0-1.build-341.1"
arch=("amd64" "arm64")
pkgdesc="Network benchmarking tool for firewalls and connection tracking"
url='https://www.ipfire.org/fireperf'
license=('GPL-3.0-or-later')
repology=("project: fireperf")
maintainer=("Christian F. Brinkmann <christian.brinkmann09@gmail.com>")
depends=("libc6>=2.35" "libncursesw6>=6" "libtinfo6>=6" "liburing2>=2.3")
breaks=("${gives}")
replaces=("${gives}")
source=("https://repo.ipfire.org/debian/fireperf/master/pool/bookworm/main/${CARCH}/fireperf_${pkgver}_${CARCH}.deb")
sha256sums_amd64=("c47f3f030e8d3f4591dbeee68d78048a40c43600f8a7c2a80241484746bedc51")
sha256sums_arm64=("fbc764ecf1a8f70eaf238ba71ed26a4ea3cedcbabab176c9bd385b6986b6b9c0")

post_install() {
  fancy_message info "fireperf.service listens on TCP port 5001 by default; enable it with 'sudo systemctl enable --now fireperf.service'."
}
