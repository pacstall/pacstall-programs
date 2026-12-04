pkgname="socialmediascraper-mcp"
pkgver="0.1.1"
pkgrel="1"
arch=('amd64')
url="https://socialmediascraper.org/"
bugs="https://github.com/aistudio12/socialmediascraper-mcp-node/issues"
maintainer=("shisan12323 <rhua4070@gmail.com>")
pkgdesc="Local Node stdio MCP operation discovery and synthetic request previews
Free MIT adapter with a dated 197-operation catalog. Real provider data is a separate paid service, disabled by default. No API key or credits included."
license=('MIT' 'Apache-2.0' 'BSD-3-Clause')
depends=('nodejs>=20')
pacdeps=('nodejs-lts-deb')
source=(
  "https://github.com/aistudio12/socialmediascraper-mcp-node/releases/download/v0.1.1/socialmediascraper-mcp-0.1.1.tgz"
  "https://raw.githubusercontent.com/aistudio12/socialmediascraper-mcp-node/bd8a209862a32f5e713006b0451aa5ee10a4c816/examples/homebrew/npm-shrinkwrap.json"
  "https://raw.githubusercontent.com/aistudio12/socialmediascraper-mcp-node/bd8a209862a32f5e713006b0451aa5ee10a4c816/examples/homebrew/smoke.cjs"
  "https://registry.npmjs.org/@modelcontextprotocol/core/-/core-2.4.0.tgz"
  "https://registry.npmjs.org/@modelcontextprotocol/server/-/server-2.4.0.tgz"
  "https://registry.npmjs.org/ajv/-/ajv-8.20.0.tgz"
  "https://registry.npmjs.org/fast-deep-equal/-/fast-deep-equal-3.1.3.tgz"
  "https://registry.npmjs.org/fast-uri/-/fast-uri-3.1.9.tgz"
  "https://registry.npmjs.org/json-schema-traverse/-/json-schema-traverse-1.0.0.tgz"
  "https://registry.npmjs.org/require-from-string/-/require-from-string-2.0.2.tgz"
  "https://registry.npmjs.org/zod/-/zod-4.6.7.tgz"
)
sha256sums=(
  "98d24faf67114de1596645e40f5808fe514c0acec27a0b8c410aa735439fcc0e"
  "3668fd9e3a8b40dd516329dcb7929032765f7bdc87f00fb51d0c372895a0997f"
  "ee67d4e7e003aeb912f4c802261c9c9a1b1c4255033247529ee7df7c1798a74c"
  "e0c1eb59e43eeb6c9912e8f4dbd0c473976cdd4dda21f9473958d2bd15e3a98c"
  "5fe197468cda6f6b1244408b7a418d263e4b2c936add391a0094dcb10e5e49f7"
  "b2f0b3a893bbb8cc5efb6814f08b1499e19e31d5dd73683f5893382f48f6e7b3"
  "b019a0980f27638dc3f85836b0e478f188e00d7a6e5852c0819fa86f56e47b8f"
  "4f5a67f7b61110aae7b3ad38e806627f5712f4c150bd38eb804a562e69a9ee5e"
  "023222622df29fc274bde5d3590e47aa1d4a8e3c1d6e2aba029948ed79799b21"
  "cb694a4965908f7775a0c757f00cf4e624d193cd71d77988fbcca0f597b88d82"
  "84efd155bed93270286e793fc951be270b536cbd5b0eeb111f0fa3967201d698"
)
noextract=(
  "npm-shrinkwrap.json"
  "smoke.cjs"
  "core-2.4.0.tgz"
  "server-2.4.0.tgz"
  "ajv-8.20.0.tgz"
  "fast-deep-equal-3.1.3.tgz"
  "fast-uri-3.1.9.tgz"
  "json-schema-traverse-1.0.0.tgz"
  "require-from-string-2.0.2.tgz"
  "zod-4.6.7.tgz"
)

prepare() {
  cd "${srcdir}/package"
  cp "${srcdir}/npm-shrinkwrap.json" npm-shrinkwrap.json
  # npm12 requires this filename; keep the exact original verified lock bytes.
  cp npm-shrinkwrap.json package-lock.json
  : > "${srcdir}/npm-userconfig"
  : > "${srcdir}/npm-globalconfig"
}

build() {
  cd "${srcdir}/package"
  local tarball
  for tarball in core-2.4.0.tgz server-2.4.0.tgz ajv-8.20.0.tgz fast-deep-equal-3.1.3.tgz fast-uri-3.1.9.tgz json-schema-traverse-1.0.0.tgz require-from-string-2.0.2.tgz zod-4.6.7.tgz; do
    env -u NODE_AUTH_TOKEN -u NPM_TOKEN \
      NPM_CONFIG_USERCONFIG="${srcdir}/npm-userconfig" \
      NPM_CONFIG_GLOBALCONFIG="${srcdir}/npm-globalconfig" \
      NPM_CONFIG_CACHE="${srcdir}/npm-cache" \
      npm cache add "${srcdir}/${tarball}" --offline --ignore-scripts
  done
  env -u NODE_AUTH_TOKEN -u NPM_TOKEN \
    NPM_CONFIG_USERCONFIG="${srcdir}/npm-userconfig" \
    NPM_CONFIG_GLOBALCONFIG="${srcdir}/npm-globalconfig" \
    NPM_CONFIG_CACHE="${srcdir}/npm-cache" \
    npm ci --offline --omit=dev --ignore-scripts --no-audit --no-fund
  cmp npm-shrinkwrap.json package-lock.json
  cmp npm-shrinkwrap.json "${srcdir}/npm-shrinkwrap.json"
}

check() {
  SOCIALMEDIASCRAPER_ENABLE_PAID_REQUESTS=false SOCIALMEDIASCRAPER_PROCESS_BUDGET_USD=0 \
    node "${srcdir}/smoke.cjs" "${srcdir}/package/src/cli.js"
}

package() {
  cd "${srcdir}/package"
  install -dm755 "${pkgdir}/usr/lib/${pkgname}" "${pkgdir}/usr/bin"
  cp -a src catalog node_modules "${pkgdir}/usr/lib/${pkgname}/"
  local file
  for file in LICENSE README.md PRIVACY.md PUBLICATION_STATUS.md SECURITY.md PROVENANCE.json package.json npm-shrinkwrap.json package-lock.json; do
    install -m644 "${file}" "${pkgdir}/usr/lib/${pkgname}/"
  done
  cat > "${pkgdir}/usr/bin/${pkgname}" << 'WRAPPER'
#!/bin/sh
exec /usr/bin/node /usr/lib/socialmediascraper-mcp/src/cli.js "$@"
WRAPPER
  chmod 755 "${pkgdir}/usr/bin/${pkgname}"
  install -Dm644 LICENSE "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
