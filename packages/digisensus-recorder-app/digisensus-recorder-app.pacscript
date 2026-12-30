pkgname="digisensus-recorder-app"
gives="digisensus-recorder"
arch=("amd64" "arm64")
pkgver="1.7.2"
_build="4"
pkgdesc="Call recorder with transcripts and AI meeting notes
Records Zoom, Google Meet, Microsoft Teams and other calls with no bot joining the call."
url='https://digisensus.com/call-recorder-mac/'
bugs='https://github.com/Digisensus/digisensus-recorder-linux/issues'
license=('GPL-3.0-only')
maintainer=("Digisensus <info@digisensus.com>")
depends=("libc6>=2.34" "fuse3 | fuse" "libpulse0" "libfontconfig1" "libx11-6" "libxext6" "libxrandr2" "libxi6" "libxcursor1" "libice6" "libsm6")
source=("com.digisensus.recorder.png::https://raw.githubusercontent.com/Digisensus/digisensus-recorder-linux/refs/tags/v${pkgver}/src/DigisensusRecorder.App/Assets/AppIcon.png")
source_amd64=("${gives}-${pkgver}.AppImage::https://github.com/Digisensus/digisensus-recorder-linux/releases/download/v${pkgver}/Digisensus-Recorder-${pkgver}-${_build}-x86_64.AppImage")
source_arm64=("${gives}-${pkgver}.AppImage::https://github.com/Digisensus/digisensus-recorder-linux/releases/download/v${pkgver}/Digisensus-Recorder-${pkgver}-${_build}-aarch64.AppImage")
sha256sums=("a8b8f266f8353ab8c8bd4db0b34e589515ffe2ec154087a2b9fed42f1b3ac029")
sha256sums_amd64=("334067484a0aee3aa5648f584b5657e8dc166b46727147541a06795b4d741282")
sha256sums_arm64=("69261f046ca80eaf8cdc83b35c95b904d6a578bbfa33e66f4fa25c281aeb43ef")

package() {
  install -Dm755 "${gives}-${pkgver}.AppImage" "${pkgdir}/opt/${gives}/${gives}.AppImage"
  install -Dm644 "com.digisensus.recorder.png" -t "${pkgdir}/usr/share/icons/hicolor/256x256/apps"
  mkdir -p "${pkgdir}/usr/bin" "${pkgdir}/usr/share/applications"
  ln -sf "/opt/${gives}/${gives}.AppImage" "${pkgdir}/usr/bin/${gives}"
  cat << EOF > "${pkgdir}/usr/share/applications/com.digisensus.recorder.desktop"
[Desktop Entry]
Type=Application
Name=Digisensus Recorder
Comment=Call recorder with transcripts and AI meeting notes
Exec=env APPIMAGELAUNCHER_DISABLE=1 /usr/bin/${gives}
Icon=com.digisensus.recorder
Categories=AudioVideo;Audio;Recorder;
StartupWMClass=com.digisensus.recorder
Terminal=false
EOF
}
