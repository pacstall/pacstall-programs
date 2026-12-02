pkgname="digisensus-recorder-app"
gives="digisensus-recorder"
arch=("amd64" "arm64")
pkgver="1.6.1"
_build="2"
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
sha256sums_amd64=("6e79264341b6235d79011e5c1ee7afffa3920ed894c400f63ff22fc876345f9e")
sha256sums_arm64=("2fec219327634e63624d8fcca6d33ffa2b97ccbce56c5404ec0d2b6ea88112b4")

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
