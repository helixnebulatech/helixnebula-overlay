# Copyright 2026 helixnebulatech
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
inherit python-any-r1 toolchain-funcs

DESCRIPTION="Hardened memory allocator from GrapheneOS"
HOMEPAGE="https://github.com/GrapheneOS/hardened_malloc"
SRC_URI="https://github.com/GrapheneOS/hardened_malloc/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+cxx llvm-libunwind test"
# The test suite checks sized delete, which needs the C++ allocator.
REQUIRED_USE="test? ( cxx )"
RESTRICT="!test? ( test )"

# With USE=cxx every program loading the library needs the C++ runtime.
# libc++abi does not depend on libunwind, so list it explicitly.
RDEPEND="
	cxx? (
		llvm-libunwind? (
			llvm-runtimes/libcxx
			llvm-runtimes/libcxxabi
			llvm-runtimes/libunwind
		)
		!llvm-libunwind? ( sys-devel/gcc:*[cxx] )
	)
"
BDEPEND="test? ( ${PYTHON_DEPS} )"

pkg_setup() {
	use test && python-any-r1_pkg_setup
}

hm_make() {
	# CFLAGS/LDFLAGS are taken from the environment so the Makefile appends its own.
	emake \
		CC="$(tc-getCC)" \
		CXX="$(tc-getCC)" \
		CONFIG_NATIVE=false \
		CONFIG_WERROR=false \
		CONFIG_CXX_ALLOCATOR=$(usex cxx true false) \
		"$@"
}

src_compile() {
	local v suffix
	for v in default light; do
		[[ ${v} == default ]] && suffix= || suffix=-${v}
		LDFLAGS="${LDFLAGS} -Wl,-soname,libhardened_malloc${suffix}.so" \
			hm_make VARIANT="${v}"
	done
}

src_test() {
	# Upstream only supports testing the default variant.
	hm_make CXX="$(tc-getCXX)" test
}

src_install() {
	dolib.so out/libhardened_malloc.so out-light/libhardened_malloc-light.so
	doheader include/h_malloc.h
	dodoc README.md
}

pkg_postinst() {
	elog "hardened_malloc is not used automatically. Either link it into programs:"
	elog "  LDFLAGS=\"\${LDFLAGS} -Wl,--push-state,--no-as-needed,-lhardened_malloc,--pop-state\""
	elog "(exclude ${CATEGORY}/${PN} and your libc via package.env), or preload it:"
	elog "  LD_PRELOAD=${EPREFIX}/usr/$(get_libdir)/libhardened_malloc.so program"
	elog "The light variant is libhardened_malloc-light.so."
	elog "Set vm.max_map_count to at least 1048576 (see the upstream README)."
}
