pkgname="fireperf-deb"
gives="fireperf"
pkgver="0.4.0-1"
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
sha256sums_amd64=("208b7e1ef72b674efe0e328ba51f9f817e0dbe9c566bd2d3d0d6e6cb392920b7")
sha256sums_arm64=("390706354b5122f4aad5907294437a626967fc424832674b87566f550c9bcd01")

post_install() {
  fancy_message info "fireperf.service listens on TCP port 5001 by default; enable it with 'sudo systemctl enable --now fireperf.service'."
}
