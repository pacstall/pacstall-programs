pkgname="ibus-lotuskey-deb"
gives="ibus-lotuskey"
pkgver="2.5.1"
arch=("amd64" "arm64")
pkgdesc="Native Vietnamese Input Method Engine for Linux (IBus / Fcitx5 / UInput)"
url='https://github.com/victorpham1995/lotuskey'
license=('MIT')
maintainer=("Victor Pham <longphamhoang108@gmail.com>")
depends=("ibus" "libibus-1.0-5" "python3" "python3-gi" "gir1.2-gtk-3.0" "gir1.2-gdkpixbuf-2.0" "librsvg2-common")
optdepends=(
  "gir1.2-ibus-1.0: IBus introspection support"
  "libnotify-bin: desktop notifications"
  "fcitx5: Fcitx5 synchronization"
  "wtype: Wayland UInput daemon support"
  "xdotool: X11 UInput daemon support"
)
breaks=("${gives}")
replaces=("${gives}")
source_amd64=("https://github.com/victorpham1995/lotuskey/releases/download/v${pkgver}/ibus-lotuskey_${pkgver}_amd64.deb")
sha256sums_amd64=("10bbc5186dfa2adf8b998257a3ca0b5cfb457c7c663d87086ee4531918408f91")
source_arm64=("https://github.com/victorpham1995/lotuskey/releases/download/v${pkgver}/ibus-lotuskey_${pkgver}_arm64.deb")
sha256sums_arm64=("bafa01910e95e35ee9a8e19a15f88f7cadc55419ed3bacd04ddb4dd1a71f4873")
