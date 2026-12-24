pkgname="wye"
pkgver="1.1.3"
pkgdesc="Browser picker that sends every link to the right browser or profile"
url='https://www.soldunov.dev/work/wye'
license=("MIT")
arch=("amd64" "arm64")
source=("@${pkgname}~${pkgver}::https://github.com/psoldunov/wye/archive/refs/tags/v${pkgver}.tar.gz")
sha256sums=("b7fd0dbde01ec38db0e1715c6394896b763f8f7103da6152802c541eb7fee42a")
maintainer=("Philipp Soldunov <69530789+psoldunov@users.noreply.github.com>")
external_connection=true
makedepends=(
  "cargo>=1.93"
  "rustc>=1.93"
  "lld"
  "pkg-config"
  "qt6-base-dev"
  "qt6-base-dev-tools"
  "qt6-declarative-dev"
  "qt6-declarative-dev-tools"
  "libkf6windowsystem-dev"
  "libgl-dev"
  "libxkbcommon-dev"
  "libgtk-4-dev>=4.22"
  "libadwaita-1-dev>=1.9"
  "libgtksourceview-5-dev>=5.18"
  "libgtk4-layer-shell-dev"
  "libglib2.0-dev-bin"
)
depends=(
  "default-dbus-session-bus | dbus-session-bus"
  "libgtk-4-1>=4.22"
  "libadwaita-1-0>=1.9"
  "libgtksourceview-5-0>=5.18"
  "libgtk4-layer-shell0"
  "libkf6windowsystem6"
  "libqt6quickcontrols2-6"
  "libqt6widgets6"
  "libxkbcommon0"
  "qml6-module-qtqml"
  "qml6-module-qtqml-workerscript"
  "qml6-module-qtquick"
  "qml6-module-qtquick-controls"
  "qml6-module-qtquick-dialogs"
  "qml6-module-qtquick-layouts"
  "qml6-module-qtquick-templates"
  "qml6-module-qtquick-window"
  "qml6-module-org-kde-kirigami"
  "qml6-module-org-kde-kirigamiaddons-components"
  "qml6-module-org-kde-kirigamiaddons-formcard"
  "qml6-module-org-kde-layershell"
  "qml6-module-org-kde-syntaxhighlighting"
  "qml6-module-org-kde-desktop"
  "qml6-module-org-kde-kquickcontrols"
  "qt6-svg-plugins"
  "qt6-wayland"
  "adwaita-icon-theme"
  "hicolor-icon-theme"
)

build() {
  cd "${pkgname}~${pkgver}"
  export CARGO_HOME="${srcdir}/cargo-home"
  export CARGO_TARGET_DIR=target
  export QMAKE=/usr/lib/qt6/bin/qmake
  cargo build -j"${NCPU}" --release --locked \
    --package wye --package wye-native-host --package wye-ui --package wye-gtk
}

package() {
  cd "${pkgname}~${pkgver}"
  packaging/install.sh --destdir "${pkgdir}" --prefix /usr --target-dir target/release
  install -Dm644 LICENSE -t "${pkgdir}/usr/share/licenses/${pkgname}/"
}
