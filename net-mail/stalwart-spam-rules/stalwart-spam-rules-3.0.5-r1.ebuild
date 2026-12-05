# Copyright 2026 helixnebulatech
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..15} )
inherit python-any-r1

DESCRIPTION="Spam filter rules for the Stalwart mail server"
HOMEPAGE="https://github.com/stalwartlabs/spam-filter"
# Built from the v3.0.5 tag (commit dcb170a9) with upstream's own generator, as its release
# workflow does; the released spam-filter-rules.json.gz holds the same JSON.
# Stalwart imports them from disk (SpamSettings.spamFilterRulesUrl = file://...).
SRC_URI="https://github.com/stalwartlabs/spam-filter/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/spam-filter-${PV}"

LICENSE="|| ( Apache-2.0 MIT )"
SLOT="0"
KEYWORDS="~amd64"

# The generator only needs tomllib (Python 3.11 and later).
BDEPEND="${PYTHON_DEPS}"

src_compile() {
	"${EPYTHON}" generate_rules_json.py || die
}

src_install() {
	insinto /usr/share/stalwart
	newins spam-filter-rules.json.gz "spam-filter-rules-${PV}.json.gz"
	dodoc CHANGELOG.md README.md
}
