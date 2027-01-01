pkgname="wifit3"
pkgver="0.7.1"
pkgdesc="USB Wi-Fi security auditor with a Textual terminal interface"
url='https://github.com/derv82/wifit3'
arch=("amd64" "arm64")
depends=("python3")
pacdeps=("python3-uv")
breaks=("wifit3-beta")
replaces=("wifit3-beta")
license=("GPL-2.0-only")
maintainer=("Niamot <58494481+niam0t@users.noreply.github.com>")
source=("${url}/archive/refs/tags/v${pkgver}.tar.gz")
sha256sums=("b62ebde767d9047bd5f1490f7efe59645f02a3ac186059fa427c213c4f1203fb")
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
