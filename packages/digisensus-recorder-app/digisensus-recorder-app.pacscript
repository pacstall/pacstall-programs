pkgname="digisensus-recorder-app"
gives="digisensus-recorder"
arch=("amd64" "arm64")
pkgver="1.6.0"
_build="1"
pkgdesc="Call recorder with transcripts and AI meeting notes
Records Zoom, Google Meet, Microsoft Teams and other calls with no bot joining the call."
url='https://digisensus.com/call-recorder-mac/'
bugs='https://github.com/Digisensus/digisensus-recorder-linux/issues'
license=('GPL-3.0-only')
maintainer=("Digisensus <info@digisensus.com>")
depends=("libc6>=2.34" "fuse3 | fuse" "libpulse0" "libfontconfig1" "libx11-6" "libxext6" "libxrandr2" "libxi6" "libxcursor1" "libice6" "libsm6")
source=("com.digisensus.recorder.png::https://raw.githubusercontent.com/Digisensus/digisensus-recorder-linux/refs/tags/v${pkgver}/src/DigisensusRecorder.App/Assets/AppIcon.png")
source_amd64=("${gives}-${pkgver}.AppImage::https://github.com/Digisensus/digisensus-recorder-linux/releases/download/v${pkgver}/Digisensus-Recorder-${pkgver}-${_build}-linux-x64.AppImage")
source_arm64=("${gives}-${pkgver}.AppImage::https://github.com/Digisensus/digisensus-recorder-linux/releases/download/v${pkgver}/Digisensus-Recorder-${pkgver}-${_build}-linux-arm64.AppImage")
sha256sums=("a8b8f266f8353ab8c8bd4db0b34e589515ffe2ec154087a2b9fed42f1b3ac029")
sha256sums_amd64=("ef5eed981ecfffc4c0bbe9fd588a6b7d2e7a6524a15b8434adddd8e6c302ce9f")
sha256sums_arm64=("50fe5cbca4818b8d23fff52b262ddf24282bee7126110cb4503d04b05160da38")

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
