# Copyright 2026 helixnebulatech
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Web administration panel for the Stalwart mail server (prebuilt)"
HOMEPAGE="https://github.com/stalwartlabs/webui"
# No signature or attestation on GitHub: the Manifest hash is the one from the GitHub API
# (sha256 2c650f9c155bdb7b4087c0a55dd94f4a211dc0b160f49611cb5ad80383d1b1b7, checked 2026-11-23).
# Stalwart reads it from disk (Application.resourceUrl = file://...): it never downloads it itself.
SRC_URI="https://github.com/stalwartlabs/webui/releases/download/v${PV}/webui.zip -> ${P}.zip"
S="${WORKDIR}"

# Upstream dual-licenses the panel under AGPL-3 and the proprietary Stalwart Enterprise
# License (SELv2); the prebuilt bundle includes both.
LICENSE="AGPL-3 Stalwart-SELv2"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror"

# Not unpacked: Stalwart reads the zip itself, so app-arch/unzip is not needed
# (pkgcheck reports MissingUnpackerDep; it does not apply here).
src_unpack() { :; }

src_install() {
	insinto /usr/share/stalwart
	newins "${DISTDIR}/${P}.zip" "webui-${PV}.zip"
}

pkg_postinst() {
	elog "Since 2.0.3, signing out no longer revokes the OAuth tokens (upstream decision:"
	elog "revoking also deleted the consent). The panel wipes them from the browser, but a"
	elog "token stolen before sign-out stays valid until it expires. Keep accessTokenExpiry"
	elog "and refreshTokenExpiry (OidcProvider) short; to cut a session at once, delete it"
	elog "under Connected Applications or change the password."
}
