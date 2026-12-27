pkgname="010editor-bin"
pkgver="17.0.2"
gives="010editor"
pkgdesc="Text and hex editor with templates"
arch=('x86_64')
url='https://www.sweetscape.com/010editor/'
depends=(
  'libastyle3'
  'libpng16-16t64'
  'libxkbcommon0'
  'libxkbcommon-x11-0'
  'libice6'
  'libsm6'
  'libx11-xcb1'
  'libxcb-icccm4'
  'libxcb-image0'
  'libxcb-keysyms1'
  'libxcb-randr0'
  'libxcb-render0'
  'libxcb-render-util0'
  'libxcb-shape0'
  'libxcb-shm0'
  'libxcb-sync1'
  'libxcb-xfixes0'
  'libxcb-xkb1'
)
source=('010editor.desktop')
source_x86_64=("https://download.sweetscape.com/010EditorLinux64Installer${pkgver}.tar.gz")
sha256sums=('e3398b117934840828a96cd33534fc9b9242ec96089c2f283add137975499766')
sha256sums_x86_64=('b6dce8f3cb4574a7aacece23b53fe2c9ca7ddf963c02d1c169a01360ae6b8a04')
maintainer=("Matthias Mailänder <matthias@mailaender.name>")
repology=("project: 010editor")

package() {
  install -d "${pkgdir}/usr/lib"
  cp -r "010editor" "${pkgdir}/usr/lib/010editor"

  # The Wayland plugin of the bundled Qt 6.4.3 causes skin related glitches, force XCB.
  install -Dm755 /dev/stdin "${pkgdir}/usr/bin/010editor" << 'EOF'
#!/bin/sh
export QT_QPA_PLATFORM=xcb
exec /usr/lib/010editor/010editor "$@"
EOF

  install -d "${pkgdir}/usr/share/icons/hicolor/128x128/apps"
  ln -s "/usr/lib/010editor/010_icon_128x128.png" "${pkgdir}/usr/share/icons/hicolor/128x128/apps/010editor.png"
  install -Dm0644 "010editor.desktop" "${pkgdir}/usr/share/applications/010editor.desktop"

  rm -r "${pkgdir}/usr/lib/010editor/uninstall"

  ln -sf "/usr/lib/x86_64-linux-gnu/libastyle.so.3" "${pkgdir}/usr/lib/010editor/lib/libastyle.so"
  ln -sf "/usr/lib/x86_64-linux-gnu/libxkbcommon.so.0" "${pkgdir}/usr/lib/010editor/lib/libxkbcommon.so.0"
  ln -sf "/usr/lib/x86_64-linux-gnu/libxkbcommon-x11.so.0" "${pkgdir}/usr/lib/010editor/lib/libxkbcommon-x11.so.0"
  rm "${pkgdir}/usr/lib/010editor/lib/"{libssl,libcrypto}.so.1.1
}
