pkgname="wifit3-beta"
gives="wifit3"
pkgver="0.8.1"
pkgdesc="Beta release of the USB Wi-Fi security auditor wifit3"
url='https://github.com/derv82/wifit3'
arch=("amd64" "arm64")
depends=("python3")
pacdeps=("python3-uv")
breaks=("wifit3")
replaces=("wifit3")
license=("GPL-2.0-only")
maintainer=("Niamot <58494481+niam0t@users.noreply.github.com>")
source=("${url}/archive/refs/tags/v${pkgver}.tar.gz")
sha256sums=("60887700a141dda4bba7dd76396ff8a922ba6d103dd068c41f7f1dd688436001")
external_connection=true

build() {
  cd "${srcdir}/wifit3-${pkgver}"
  export UV_LINK_MODE="copy"
  uv sync --locked --no-dev --no-editable --no-managed-python --python "$(command -v python3)"
}

package() {
  cd "${srcdir}/wifit3-${pkgver}"

  local site_packages
  site_packages="$(find .venv -type d -name site-packages -print -quit)"
  if [[ -z ${site_packages} || ! -d ${site_packages} ]]; then
    printf 'Could not locate the synced Python site-packages directory.\n' >&2
    return 1
  fi

  install -d "${pkgdir}/usr/lib/wifit3"
  cp -a "${site_packages}/." "${pkgdir}/usr/lib/wifit3/"

  install -d "${pkgdir}/usr/bin"
  cat > "${pkgdir}/usr/bin/wifit3" << 'LAUNCHER'
#!/bin/sh
export PYTHONPATH="/usr/lib/wifit3${PYTHONPATH:+:${PYTHONPATH}}"
exec /usr/bin/python3 -m wifit3 "$@"
LAUNCHER
  chmod 755 "${pkgdir}/usr/bin/wifit3"

  install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
