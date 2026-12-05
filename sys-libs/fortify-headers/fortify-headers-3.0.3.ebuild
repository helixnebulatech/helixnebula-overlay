# Copyright 2026 helixnebulatech
# Distributed under the terms of the GNU General Public License v2

EAPI=9

DESCRIPTION="Standalone implementation of fortify source"
HOMEPAGE="https://github.com/jvoisin/fortify-headers"

if [[ ${PV} == *9999* ]] ; then
	EGIT_REPO_URI="https://github.com/jvoisin/fortify-headers"
	inherit git-r3
else
	SRC_URI="https://github.com/jvoisin/fortify-headers/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="0BSD"
SLOT="0"
# tests/Makefile hardcodes a bundled musl toolchain
RESTRICT="test"

src_compile() {
	# The Makefile's default target is "install"
	:
}

src_install() {
	insinto /usr/include/fortify
	doins include/*.h
	insinto /usr/include/fortify/sys
	doins include/sys/*.h
	einstalldocs
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "fortify-headers is only used when its directory is searched before the libc"
		elog "headers, e.g. in make.conf:"
		elog "  CFLAGS=\"... -isystem ${EPREFIX}/usr/include/fortify\""
		elog "  CXXFLAGS=\"... -isystem ${EPREFIX}/usr/include/fortify\""
		elog "GCC and Clang already define _FORTIFY_SOURCE=2 when optimizing (3 with"
		elog "USE=hardened). For level 3, add -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3."
		elog "Packages that use strip-flags drop -isystem and are not fortified."
	fi
}
