# Copyright 2026 helixnebulatech
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Source of the v1.2.4 tag (commit efe45e29), the same commit that Stalwart's release workflow
# signed with Sigstore for the official binaries (net-mail/stalwart-mail-bin). CRATES lists every
# registry crate of that commit's Cargo.lock (also those for other platforms or features: cargo
# needs the whole lock file); the cargo eclass checks each .crate against Cargo.lock.
MY_COMMIT="efe45e298babd96a7c20118bdb465990ff73a754"
# Stalwart's forks, pulled in through [patch.crates-io] in the workspace Cargo.toml.
HICKORY_COMMIT="b58ab83a40da3a65f8bc29c8e951b612b5025659"
# librocksdb-sys from stalwartlabs/rust-rocksdb. Its RocksDB and snappy sources are git
# submodules, missing from GitHub's tarball, so they are fetched at the commits the fork pins:
# stalwartlabs/rocksdb is upstream v11.8.1 plus one commit (facebook/rocksdb#15415), snappy is
# the upstream 1.2.0 tag.
RUST_ROCKSDB_COMMIT="f6169ca36d74c15637f8c6396c34e82aa73d0d47"
ROCKSDB_COMMIT="d2ea7067099d57c5c85bd076f2cc1ca8fb4c5d04"
SNAPPY_COMMIT="23b3286820105438c5dbb9bc22f1bb85c5812c8a"

CRATES="
	adler2@2.0.1
	adler32@1.2.0
	aead@0.6.1
	aes-gcm-siv@0.12.1
	aes-gcm@0.11.1
	aes@0.8.4
	aes@0.9.4
	ahash@0.8.16
	aho-corasick@1.1.5
	allocator-api2@0.2.22
	ammonia@4.2.6
	android_system_properties@0.1.7
	anyhow@1.0.105
	ar_archive_writer@0.5.5
	arc-swap@1.9.5
	arcstr@1.2.0
	argon2@0.6.0
	array-const-fn-init@0.1.1
	array-init@2.1.0
	arrayref@0.3.9
	arrayvec@0.7.9
	asn1-rs-derive@0.6.0
	asn1-rs-impl@0.2.0
	asn1-rs@0.7.2
	async-compression@0.4.54
	async-lock@3.5.0
	async-nats@0.53.0
	async-recursion@1.2.0
	async-stream-impl@0.3.6
	async-stream@0.3.6
	async-trait@0.1.92
	atomic-waker@1.1.2
	autocfg@1.5.1
	aws-lc-rs@1.19.0
	aws-lc-sys@0.47.0
	azure_core@1.1.0
	azure_core_macros@1.0.0
	azure_identity@1.0.0
	azure_storage_blob@1.1.0
	azure_storage_common@1.0.0
	base16ct@1.0.0
	base32@0.5.1
	base64@0.22.1
	base64@0.23.1
	base64ct@1.8.3
	bincode@2.0.1
	bincode_derive@2.0.1
	bindgen@0.72.1
	bit-set@0.8.0
	bit-vec@0.8.0
	bit-vec@0.9.1
	bitflags@2.13.2
	bitpacking@0.9.3
	blake2@0.11.0
	blake3@1.8.9
	block-buffer@0.10.4
	block-buffer@0.12.1
	block-buffer@0.9.0
	blowfish@0.7.0
	bs58@0.5.1
	bstr@1.14.0
	btoi@0.5.0
	bumpalo@3.20.4
	bytecheck@0.8.3
	bytecheck_derive@0.8.3
	bytecount@0.6.9
	bytemuck@1.25.2
	byteorder-lite@0.1.0
	byteorder@1.5.1
	bytes@1.12.2
	bzip2-sys@0.1.13+1.0.8
	bzip2@0.6.1
	calendrical_calculations@0.2.4
	castaway@0.2.4
	cc@1.13.0
	cexpr@0.6.0
	cfb@0.14.0
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	chrono@0.4.45
	cipher@0.2.5
	cipher@0.4.4
	cipher@0.5.2
	clang-sys@1.9.1
	cmake@0.1.58
	cmov@0.5.4
	codepage-437@0.1.0
	color_quant@1.1.0
	combine@4.6.9
	compact_str@0.10.0
	compression-codecs@0.4.49
	compression-core@0.4.34
	console@0.16.7
	const-oid@0.10.3
	const-oid@0.9.6
	const_format@0.2.37
	const_format_proc_macros@0.2.37
	constant_time_eq@0.4.2
	constant_time_eq@0.6.2
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core_detect@1.0.0
	core_maths@0.1.1
	cpubits@0.1.1
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crc-fast@1.10.0
	crc16@0.4.0
	crc32fast@1.5.6
	critical-section@1.2.0
	crossbeam-channel@0.5.17
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-queue@0.3.14
	crossbeam-utils@0.8.23
	crossbeam@0.8.5
	crunchy@0.2.4
	crypto-bigint@0.7.12
	crypto-common@0.1.7
	crypto-common@0.2.2
	crypto-mac@0.10.0
	crypto-primes@0.7.2
	cssparser@0.38.0
	csv-core@0.1.13
	csv@1.4.0
	ctr@0.10.1
	ctutils@0.4.9
	darling@0.20.11
	darling@0.23.0
	darling@0.24.1
	darling_core@0.20.11
	darling_core@0.23.0
	darling_core@0.24.1
	darling_macro@0.20.11
	darling_macro@0.23.0
	darling_macro@0.24.1
	dary_heap@0.3.9
	data-encoding@2.11.1
	data-url@0.3.2
	deadpool-postgres@0.14.2
	deadpool-runtime@0.3.1
	deadpool@0.13.1
	decancer@4.0.0
	deflate64@0.1.12
	der-parser@10.0.0
	der@0.7.10
	der@0.8.3
	deranged@0.5.9
	derive_builder@0.20.2
	derive_builder_core@0.20.2
	derive_builder_macro@0.20.2
	digest@0.10.7
	digest@0.11.3
	digest@0.9.0
	dirs-sys@0.5.0
	dirs@6.0.0
	displaydoc@0.2.7
	dns-update@0.6.5
	dtoa-short@0.3.5
	dtoa@1.0.11
	dunce@1.0.5
	dyn-clone@1.0.20
	ecdsa@0.17.0
	ed448-goldilocks@0.9.0
	either@1.19.0
	elliptic-curve@0.14.3
	encode_unicode@1.0.0
	encodify@1.0.3
	encoding_rs@0.8.44
	equivalent@1.0.3
	errno@0.3.15
	euclid@0.22.14
	evalexpr@14.0.0
	event-listener-strategy@0.5.4
	event-listener@5.4.2
	fallible-iterator@0.2.0
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	fancy-regex@0.20.2
	fastbloom@0.17.0
	fastrand@2.5.0
	faststr@0.2.34
	fdeflate@0.3.7
	fearless_simd@1.3.0
	fearless_simd_macros@0.1.0
	ff@0.14.0
	fiat-crypto@0.1.20
	fiat-crypto@0.3.0
	find-msvc-tools@0.1.17
	fixed_decimal@0.7.3
	fixedbitset@0.5.9
	flate2@1.1.11
	float-cmp@0.9.0
	flume@0.11.1
	fnv@1.0.7
	foldhash@0.1.5
	foldhash@0.2.0
	form-data@0.6.0
	form_urlencoded@1.2.3
	foundationdb-gen@0.11.0
	foundationdb-macros@0.4.0
	foundationdb-sys@0.11.0
	foundationdb-tuple@0.11.0
	foundationdb@0.11.0
	fs_extra@1.3.0
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	generic-array@0.14.7
	gethostname@1.1.0
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.4
	ghash@0.6.0
	gif@0.14.2
	git-version-macro@0.3.9
	git-version@0.3.9
	glob@0.3.4
	group@0.14.0
	h2@0.4.21
	hashbrown@0.12.3
	hashbrown@0.14.5
	hashbrown@0.15.5
	hashbrown@0.16.1
	hashbrown@0.17.2
	hashify@0.3.2
	hashlink@0.12.2
	heck@0.5.0
	hermit-abi@0.5.3
	hex@0.4.3
	hkdf@0.13.0
	hmac@0.10.1
	hmac@0.12.1
	hmac@0.13.0
	home@0.5.12
	html5ever@0.40.1
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.6.0
	httparse@1.10.1
	httpdate@1.0.3
	humantime@2.4.0
	hybrid-array@0.4.15
	hyper-rustls@0.27.10
	hyper-util@0.1.21
	hyper@1.13.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	icu_calendar@2.4.0
	icu_calendar_data@2.4.0
	icu_collections@2.4.0
	icu_datetime@2.4.0
	icu_datetime_data@2.4.0
	icu_decimal@2.4.0
	icu_decimal_data@2.4.0
	icu_locale@2.4.0
	icu_locale_core@2.4.0
	icu_locale_data@2.4.0
	icu_locale_fallback@2.4.0
	icu_locale_fallback_data@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_pattern@0.5.1
	icu_plurals@2.4.0
	icu_plurals_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	icu_time@2.4.0
	icu_time_data@2.4.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	image-webp@0.2.5
	image@0.25.10
	imagesize@0.15.0
	include-flate-codegen@0.3.5
	include-flate-compress@0.3.5
	include-flate@0.3.5
	indexmap@1.9.3
	indexmap@2.14.2
	infer@0.22.0
	inout@0.1.4
	inout@0.2.6
	insta@1.49.0
	ipconfig@0.3.4
	ipnet@2.12.3
	ipnetwork@0.20.0
	itertools@0.13.0
	itertools@0.14.0
	itertools@0.15.0
	itoa@1.0.19
	ixdtf@0.6.7
	jieba-macros@0.11.0
	jieba-rs@0.11.0
	jiff-core@0.1.8
	jiff-core@1.1.0
	jiff-static@0.2.46
	jiff-static@1.1.0
	jiff-tzdb-platform@0.1.3
	jiff-tzdb-platform@1.0.0
	jiff-tzdb@0.1.10
	jiff-tzdb@1.0.0
	jiff@0.2.46
	jiff@1.1.0
	jni-macros@0.22.4
	jni-sys-macros@0.4.1
	jni-sys@0.4.1
	jni@0.22.4
	jobserver@0.1.35
	js-sys@0.3.107
	json5@0.4.1
	jsonwebtoken@12.0.0
	keccak@0.1.6
	keccak@0.2.2
	keep-client@1.0.0
	keep-proto@1.0.0
	keyed-set@1.1.0
	keyed_priority_queue@0.4.2
	konst@0.2.20
	konst_macro_rules@0.2.19
	kurbo@0.13.1
	lazy_static@1.5.1
	lber@0.5.1
	ldap3@0.12.1
	libbz2-rs-sys@0.2.7
	libc@0.2.191
	libflate@2.3.2
	libflate_lz77@2.3.0
	libloading@0.8.9
	libm@0.2.16
	libredox@0.1.25
	libsqlite3-sys@0.40.0
	libz-sys@1.1.33
	linked-hash-map@0.5.6
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	lock_api@0.5.0
	log@0.4.35
	lru-cache@0.1.2
	lru-slab@0.1.3
	lru@0.18.5
	lz4-sys@1.11.1+lz4-1.10.0
	lz4_flex@0.10.0
	lz4_flex@0.14.2
	lzma-rust2@0.25.0
	mail-auth@0.17.1
	mail-builder@2.0.1
	mail-parser@1.0.4
	manyhow-macros@0.11.4
	manyhow@0.11.4
	maplit@1.0.2
	markup5ever@0.40.0
	matchers@0.2.0
	md-5@0.11.0
	md-5@0.9.1
	md5@0.8.1
	memchr@2.8.4
	memory-stats@1.2.0
	mime@0.3.18
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.5
	moka@0.12.16
	moxcms@0.8.1
	multiversion_no_op@1.0.0
	munge@0.4.7
	munge_macro@0.4.7
	mysql-common-derive@0.32.2
	mysql_async@0.37.1
	mysql_common@0.37.3
	nanorand@0.7.0
	ndk-context@0.1.1
	new_debug_unreachable@1.0.6
	nix@0.30.1
	nix@0.32.0
	no-std-net@0.6.0
	no_std_io2@0.9.4
	nohash-hasher@0.2.0
	nom@7.1.3
	nonempty-collections@0.3.1
	nu-ansi-term@0.50.3
	num-bigint-dig@0.8.6
	num-bigint@0.4.8
	num-bigint@0.5.1
	num-complex@0.4.6
	num-conv@0.2.2
	num-integer@0.1.47
	num-iter@0.1.46
	num-rational@0.4.2
	num-traits@0.2.19
	num@0.4.3
	num_cpus@1.17.0
	num_enum@0.7.6
	num_enum_derive@0.7.6
	objc2-core-foundation@0.3.2
	objc2-system-configuration@0.3.2
	object@0.39.1
	oid-registry@0.8.1
	once_cell@1.21.4
	opaque-debug@0.3.1
	openssl-probe@0.2.2
	openssl-sys@0.9.118
	option-ext@0.2.0
	p256@0.14.0
	p384@0.14.0
	papaya@0.2.5
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot@0.13.0
	parking_lot_core@0.10.0
	parking_lot_core@0.9.12
	password-hash@0.6.1
	paste@1.0.15
	pbkdf2@0.13.0
	pem-rfc7468@0.7.0
	pem-rfc7468@1.0.0
	pem@4.0.0
	percent-encoding@2.3.2
	pest@2.9.7
	pest_derive@2.9.7
	pest_generator@2.9.7
	pest_meta@2.9.7
	pest_stack_guard@1.0.1
	petgraph@0.8.3
	phc@0.6.1
	phf@0.13.1
	phf@0.14.0
	phf_codegen@0.14.0
	phf_generator@0.13.1
	phf_generator@0.14.0
	phf_macros@0.13.1
	phf_shared@0.13.1
	phf_shared@0.14.0
	pico-args@0.5.0
	pin-project-internal@1.2.0
	pin-project-lite@0.2.19
	pin-project@1.2.0
	pkcs1@0.7.5
	pkcs1@0.8.0
	pkcs8@0.10.2
	pkcs8@0.11.0
	pkg-config@0.3.34
	pnet_base@0.35.0
	pnet_datalink@0.35.0
	pnet_sys@0.35.0
	png@0.18.1
	polycool@0.4.0
	polyval@0.7.3
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	postgres-protocol@0.6.13
	postgres-types@0.2.15
	potential_utf@0.1.6
	powerfmt@0.2.1
	ppmd-rust@1.5.2
	ppv-lite86@0.2.21
	precomputed-hash@0.1.1
	prefix-trie@0.10.2
	prettyplease@0.2.37
	primefield@0.14.0
	primeorder@0.14.0
	privdrop@0.5.7
	proc-macro-crate@3.5.0
	proc-macro-error-attr3@3.1.1
	proc-macro-error3@3.1.1
	proc-macro-utils@0.10.0
	proc-macro2@1.0.107
	proxy-header@0.1.3
	psl-types@2.0.11
	psl@2.1.274
	psm@0.1.32
	ptr_meta@0.3.2
	ptr_meta_derive@0.3.2
	pwhash@1.0.0
	pxfm@0.1.30
	quick-error@2.0.1
	quick-xml@0.41.0
	quick-xml@0.42.0
	quick_cache@0.7.0
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.47
	r-efi@5.3.0
	r-efi@7.2.0
	r2d2@0.8.10
	radsort@0.1.1
	rancor@0.1.3
	rand@0.10.4
	rand@0.8.8
	rand_chacha@0.3.1
	rand_core@0.10.1
	rand_core@0.6.4
	rand_pcg@0.10.3
	rayon-core@1.13.0
	rayon@1.12.0
	rcgen@0.14.11
	rdkafka-sys@4.11.1+2.16.0
	rdkafka@0.40.0
	redis@1.8.4
	redox_syscall@0.5.18
	redox_syscall@0.9.5
	redox_users@0.5.3
	ref-cast-impl@1.0.27
	ref-cast@1.0.27
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	rend@0.5.4
	reqwest@0.13.5
	resolv-conf@0.7.6
	resvg@0.50.0
	rfc6979@0.6.0
	rgb@0.8.53
	ring@0.17.14
	ringbuffer-spsc@0.1.15
	rkyv@0.8.18
	rkyv_derive@0.8.18
	rle-decode-fast@1.0.3
	roaring@0.12.0
	rocksdb@0.25.0
	ron@0.12.3
	roxmltree@0.21.2
	rsa@0.10.0
	rsa@0.9.10
	rsqlite-vfs@0.2.0
	rtrb@0.4.1
	rusqlite@0.43.0
	rust-stemmers@1.2.0
	rustc-hash@2.1.4
	rustc_version@0.4.1
	rustflags@0.1.7
	rusticata-macros@4.1.0
	rustix@1.1.6
	rustls-native-certs@0.8.5
	rustls-pemfile@2.2.0
	rustls-pki-types@1.16.0
	rustls-platform-verifier-android@0.2.0
	rustls-platform-verifier@0.7.1
	rustls-webpki@0.103.17
	rustls@0.23.48
	rustversion@1.0.23
	rxing@0.9.4
	ryu@1.0.23
	salsa20@0.11.0
	same-file@1.0.6
	saturating@0.1.0
	schannel@0.1.30
	scheduled-thread-pool@0.2.8
	schemars@0.9.0
	schemars@1.2.3
	schemars_derive@1.2.3
	scopeguard@1.2.0
	scrypt@0.12.0
	sd-notify@0.5.0
	sec1@0.8.1
	secrecy@0.8.0
	security-framework-sys@2.17.0
	security-framework@3.7.0
	seize@0.5.1
	semver@1.0.28
	serde@1.0.229
	serde_bytes@0.11.19
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_derive_internals@0.30.0
	serde_json@1.0.157
	serde_repr@0.1.21
	serde_urlencoded@0.7.1
	serde_with@3.25.0
	serde_with_macros@3.25.0
	serde_yaml@0.9.34+deprecated
	serdect@0.4.3
	sha-1@0.9.8
	sha1@0.10.7
	sha1@0.11.0
	sha1_smol@1.0.1
	sha2-const-stable@0.1.0
	sha2@0.10.9
	sha2@0.11.3
	sha2@0.9.9
	sha3@0.10.9
	shake@0.1.0
	sharded-slab@0.1.7
	shellexpand@3.1.2
	shlex@1.3.0
	shlex@2.0.1
	signal-hook-registry@1.4.9
	signature@2.2.0
	signature@3.0.0
	simd-adler32@0.3.10
	simd_cesu8@1.2.0
	simdutf8@0.1.5
	similar@2.7.0
	similar@3.2.1
	simple_asn1@0.6.4
	simplecss@0.2.2
	siphasher@1.0.4
	slab@0.4.12
	smallvec@1.16.6
	socket2@0.5.10
	socket2@0.6.5
	sonic-number@0.1.3
	sonic-rs@0.5.12
	sonic-simd@0.1.4
	spin@0.10.1
	spin@0.9.9
	spki@0.7.3
	spki@0.8.1
	sponge-cursor@0.1.0
	sqlite-wasm-rs@0.6.3
	stabby-abi@72.1.16
	stabby-macros@72.1.16
	stabby@72.1.16
	stable_deref_trait@1.2.1
	stacker@0.1.25
	static_assertions@1.1.0
	strict-num@0.1.1
	string_cache@0.11.0
	string_cache_codegen@0.11.2
	stringprep@0.1.5
	strsim@0.11.1
	subtle@2.6.1
	svgtypes@0.16.2
	syn@2.0.119
	syn@3.0.10
	sync_wrapper@1.0.3
	synstructure@0.13.2
	synstructure@0.14.0
	system-configuration-sys@0.6.0
	system-configuration@0.8.0
	tagptr@0.2.0
	tempfile@3.27.0
	tendril@0.5.1
	termcolor@1.4.1
	thiserror-impl@2.0.21
	thiserror@2.0.21
	thread_local@1.1.10
	tikv-jemalloc-sys@0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8
	tikv-jemallocator@0.7.0
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tiny-skia-path@0.12.0
	tiny-skia@0.12.0
	tinystr@0.8.5
	tinyvec@1.13.3
	tls-listener@0.11.2
	token-cell@2.1.1
	tokio-macros@2.7.2
	tokio-postgres@0.7.19
	tokio-rustls@0.26.6
	tokio-stream@0.1.19
	tokio-tungstenite@0.30.0
	tokio-util@0.7.20
	tokio@1.54.1
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.21+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	totp-rs@6.0.0
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-log@0.2.0
	tracing-serde@0.2.0
	tracing-subscriber@0.3.23
	tracing@0.1.44
	try-lock@0.2.5
	try_map@0.3.1
	tungstenite@0.30.0
	twox-hash@1.6.3
	twox-hash@2.1.5
	typed-path@0.13.0
	typeid@1.0.3
	typenum@1.20.1
	typespec@1.1.0
	typespec_client_core@1.1.0
	typespec_macros@1.0.0
	ucd-trie@0.1.8
	uhlc@0.8.2
	unicode-bidi@0.3.18
	unicode-general-category@1.1.0
	unicode-ident@1.0.27
	unicode-normalization@0.1.26
	unicode-properties@0.1.5
	unicode-script@0.5.9
	unicode-security@0.1.3
	unicode-segmentation@1.13.3
	unicode-xid@0.2.6
	universal-hash@0.6.1
	unsafe-libyaml@0.2.11
	untrusted@0.7.1
	untrusted@0.9.0
	unty@0.0.4
	unzip-n@0.1.4
	url@2.5.9
	usvg@0.50.0
	utf8_iter@1.1.0
	utf_types@1.0.0
	uuid@1.29.3
	validated_struct@2.2.0
	validated_struct_macros@2.2.0
	valuable@0.1.1
	vcpkg@0.2.15
	vec_map@0.8.2
	version_check@0.9.5
	virtue@0.0.18
	walkdir@2.5.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasi@0.14.7+wasi-0.2.4
	wasip2@1.0.4+wasi-0.2.12
	wasite@1.0.2
	wasm-bindgen-futures@0.4.80
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	wasm-streams@0.5.0
	web-sys@0.3.107
	web-time@1.1.0
	web_atoms@0.3.0
	webpki-root-certs@1.0.12
	webpki-roots@1.0.12
	weezl@0.1.12
	whatlang@0.18.0
	whoami@2.1.3
	widestring@1.2.1
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	windows-core@0.62.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.101.0
	windows-link@0.2.1
	windows-registry@0.6.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.101.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@1.0.5
	wit-bindgen@0.57.1
	wnaf@0.14.1
	writeable@0.6.4
	x509-parser@0.18.1
	xml-rs@1.0.0
	xml@1.4.0
	xxhash-rust@0.8.21
	yasna@0.6.0
	yoke-derive@0.8.4
	yoke@0.8.4
	zenoh-buffers@1.10.2
	zenoh-codec@1.10.2
	zenoh-collections@1.10.2
	zenoh-config@1.10.2
	zenoh-core@1.10.2
	zenoh-crypto@1.10.2
	zenoh-keyexpr@1.10.2
	zenoh-link-commons@1.10.2
	zenoh-link-quic@1.10.2
	zenoh-link-quic_datagram@1.10.2
	zenoh-link-tcp@1.10.2
	zenoh-link-tls@1.10.2
	zenoh-link-udp@1.10.2
	zenoh-link@1.10.2
	zenoh-macros@1.10.2
	zenoh-plugin-trait@1.10.2
	zenoh-protocol@1.10.2
	zenoh-result@1.10.2
	zenoh-runtime@1.10.2
	zenoh-sync@1.10.2
	zenoh-task@1.10.2
	zenoh-transport@1.10.2
	zenoh-util@1.10.2
	zenoh@1.10.2
	zerocopy-derive@0.8.66
	zerocopy@0.8.66
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.2
	zeroize_derive@1.5.0
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zip@9.9.0
	zlib-rs@0.6.9
	zmij@1.0.23
	zopfli@0.8.4
	zstd-safe@8.4.0
	zstd-sys@2.2.0+zstd.1.6.0
	zstd@0.14.5
	zune-core@0.5.4
	zune-jpeg@0.5.15
	zxcvbn@3.1.2
"

declare -A GIT_CRATES=(
	# Only fetched and unpacked from here; see src_prepare
	[hickory-net]="https://github.com/stalwartlabs/hickory-dns;${HICKORY_COMMIT};hickory-dns-%commit%/crates/net"
	[hickory-proto]="https://github.com/stalwartlabs/hickory-dns;${HICKORY_COMMIT};hickory-dns-%commit%/crates/proto"
	[hickory-resolver]="https://github.com/stalwartlabs/hickory-dns;${HICKORY_COMMIT};hickory-dns-%commit%/crates/resolver"
	[librocksdb-sys]="https://github.com/stalwartlabs/rust-rocksdb;${RUST_ROCKSDB_COMMIT};rust-rocksdb-%commit%/librocksdb-sys"
)

RUST_MIN_VER="1.98.0"
LLVM_COMPAT=( {20..22} )
# libclang is only needed with USE=rocksdb (bindgen)
LLVM_OPTIONAL=1
inherit cargo llvm-r2 toolchain-funcs

DESCRIPTION="Stalwart mail and collaboration server (built from source)"
HOMEPAGE="https://stalw.art/ https://github.com/stalwartlabs/stalwart"
SRC_URI="
	https://github.com/stalwartlabs/stalwart/archive/${MY_COMMIT}.tar.gz -> ${P}.tar.gz
	rocksdb? (
		https://github.com/stalwartlabs/rocksdb/archive/${ROCKSDB_COMMIT}.tar.gz
			-> stalwart-rocksdb-${ROCKSDB_COMMIT}.gh.tar.gz
		https://github.com/google/snappy/archive/${SNAPPY_COMMIT}.tar.gz
			-> snappy-${SNAPPY_COMMIT}.gh.tar.gz
	)
	${CARGO_CRATE_URIS}
"
S="${WORKDIR}/stalwart-${MY_COMMIT}"

# Upstream dual-licenses the server under AGPL-3 and the proprietary Stalwart Enterprise
# License (SELv2); USE=enterprise builds the SELv2 code in (inactive without a license key).
LICENSE="AGPL-3 enterprise? ( Stalwart-SELv2 )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0 CDLA-Permissive-2.0
	ISC MIT MPL-2.0 Unicode-3.0 ZLIB BZIP2
	|| ( CC0-1.0 MIT-0 )
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="azure enterprise +exchange +jemalloc kafka +keep mysql nats postgres redis +rocksdb s3 sqlite zenoh"
# A data store is needed. FoundationDB is left out: it needs the system libfdb_c.
REQUIRED_USE="
	|| ( mysql postgres rocksdb sqlite )
	rocksdb? ( ${LLVM_REQUIRED_USE} )
"
# The test suite needs running databases and services.
RESTRICT="mirror test enterprise? ( bindist )"

# kafka builds the bundled librdkafka with CMake and links the system OpenSSL.
DEPEND="kafka? ( dev-libs/openssl:= )"
RDEPEND="
	${DEPEND}
	acct-group/stalwart-mail
	acct-user/stalwart-mail
	!net-mail/stalwart-mail-bin
"
# librocksdb-sys generates its bindings with bindgen, which loads libclang at build time.
BDEPEND="
	kafka? (
		dev-build/cmake
		virtual/pkgconfig
	)
	rocksdb? ( $(llvm_gen_dep 'llvm-core/clang:${LLVM_SLOT}') )
"

PATCHES=(
	# USE=-jemalloc: Rust uses the libc malloc instead of jemalloc
	"${FILESDIR}"/${P}-jemalloc-optional.patch
)

QA_FLAGS_IGNORED="usr/bin/stalwart"

pkg_setup() {
	use rocksdb && llvm-r2_pkg_setup
	rust_pkg_setup
}

# Usage: redirect_fork <crate> <repository> <branch> <path>
# Replace the crate's git line in [patch.crates-io] with a local path.
redirect_fork() {
	local url="https://github.com/stalwartlabs/${2}"
	sed -i -e "s|^${1} = { git = \"${url}\", branch = \"${3}\" }|${1} = { path = \"${4}\" }|" \
		Cargo.toml || die
	grep -q "^${1} = { path = " Cargo.toml || die "${1} was not redirected"
}

src_prepare() {
	# Upstream builds glibc x86_64 for x86-64-v2, overriding the user's RUSTFLAGS (and
	# librocksdb-sys passes target-cpu on to the C++ compiler as -march). Keep [env].
	# Without it the build targets baseline x86-64 and RocksDB computes CRC32C in software;
	# users who want it set RUSTFLAGS="-C target-cpu=..." themselves (see pkg_postinst).
	sed -i -e '/^\[target\..*x86_64/,/^rustflags/d' .cargo/config.toml || die
	if grep -q 'target-cpu' .cargo/config.toml; then
		die ".cargo/config.toml still sets target-cpu, update the sed"
	fi

	# Stalwart takes hickory-*, librocksdb-sys and rxing from its forks through
	# [patch.crates-io]. The eclass's GIT_CRATES is a [patch] too, and cargo does not patch a
	# patch, so it would try to fetch the forks. Point those entries at local copies instead.
	local h
	for h in proto net resolver; do
		redirect_fork hickory-${h} hickory-dns stalwart/0.26 \
			"${WORKDIR}/hickory-dns-${HICKORY_COMMIT}/crates/${h}"
	done

	local rs="${WORKDIR}/rust-rocksdb-${RUST_ROCKSDB_COMMIT}/librocksdb-sys"
	redirect_fork librocksdb-sys rust-rocksdb stalwart/0.25 "${rs}"
	if use rocksdb; then
		# The submodules are empty or missing in the tarball. Without rocksdb/AUTHORS,
		# build.rs runs "git submodule update", which fails without network.
		local d
		for d in rocksdb snappy; do
			if [[ -d ${rs}/${d} ]]; then
				rmdir "${rs}/${d}" || die "${rs}/${d} is not empty"
			fi
		done
		mv "${WORKDIR}/rocksdb-${ROCKSDB_COMMIT}" "${rs}/rocksdb" || die
		mv "${WORKDIR}/snappy-${SNAPPY_COMMIT}" "${rs}/snappy" || die
		[[ -f ${rs}/rocksdb/AUTHORS && -f ${rs}/snappy/snappy.cc ]] || die "RocksDB or snappy sources missing"
	fi

	# rxing: the crates.io 0.9.4 release plus the fork's only commit, in a copy of the crate
	cp -r "${ECARGO_VENDOR}/rxing-0.9.4" "${WORKDIR}/rxing-0.9.4" || die
	pushd "${WORKDIR}/rxing-0.9.4" >/dev/null || die
	eapply "${FILESDIR}"/${P}-rxing-finder-candidate-cap.patch
	popd >/dev/null || die
	redirect_fork rxing rxing finder-candidate-cap-0.9.4 "${WORKDIR}/rxing-0.9.4"

	default
}

src_configure() {
	if use rocksdb; then
		export LIBCLANG_PATH="$(get_llvm_prefix -b)/$(get_libdir)"
	fi
	# The cc crate links libstdc++ for C++ code (RocksDB, snappy) on Linux unless told
	# otherwise; LLVM profiles only have libc++.
	if [[ $(tc-get-cxx-stdlib) == libc++ ]]; then
		export CXXSTDLIB=c++
	fi

	local myfeatures=(
		$(usev azure)
		$(usev enterprise)
		$(usev exchange)
		$(usev jemalloc)
		$(usev kafka)
		$(usev keep)
		$(usev mysql)
		$(usev nats)
		$(usev postgres)
		$(usev redis)
		$(usev rocksdb rocks)
		$(usev s3)
		$(usev sqlite)
		$(usev zenoh)
	)
	cargo_src_configure --no-default-features
}

src_compile() {
	cargo_src_compile -p stalwart --bin stalwart
}

src_install() {
	dobin "$(cargo_target_dir)"/stalwart
	newinitd "${FILESDIR}"/stalwart.initd stalwart
	newconfd "${FILESDIR}"/stalwart.confd stalwart
	insinto /etc/stalwart
	newins "${FILESDIR}"/config.json config.json
	# Owner and mode of /var/lib/stalwart and /var/log/stalwart are set by the init script
	# (checkpath), so the account is not needed at build time.
	keepdir /var/lib/stalwart
	dodoc CHANGELOG.md README.md SECURITY.md
}

pkg_postinst() {
	local v
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 1.0; then
			ewarn "Stalwart 1.0 uses a new database layout: a 0.16.x database is NOT upgraded"
			ewarn "in place. Stop the service and migrate it first with stalwart-migrate:"
			ewarn "https://stalw.art/docs/migration/upgrade-0-16/"
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -ge 1.0 && ver_test "${v}" -lt 1.0.2; then
			ewarn "Upgrading from ${v}: encryption at rest was reworked in 1.0.2. Accounts that"
			ewarn "had it enabled are set to Disabled; each one must select its public key again."
			ewarn "Email.encryptAtRest and Email.encryptOnAppend moved (Encryption.atRestEnable,"
			ewarn "per-account encryptOnAppend)."
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -ge 1.0 && ver_test "${v}" -lt 1.2.4; then
			ewarn "Upgrading from ${v}: default roles created by an older version lack the newer"
			ewarn "permissions (1.1.0: sysPasskey*; 1.2.0: sysMailRule*, sysBlockedSender*,"
			ewarn "sysSafeSender*, sysCalendarSettings*, and sysExchangeGet/Update for admins;"
			ewarn "1.2.4: sysBrandingGet/Update and sysMessagingGateway* for admins). Start"
			ewarn "the server once with 'export STALWART_UPDATE_ROLE_PERMISSIONS=true' in"
			ewarn "/etc/conf.d/stalwart, then remove that line. It only adds permissions a role"
			ewarn "has neither enabled nor disabled. See"
			ewarn "https://stalw.art/docs/auth/authorization/permissions#default-roles-on-upgraded-servers"
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 1.2.4; then
			ewarn "Stalwart 1.2.4 needs web panel 2.2.0 or later (www-apps/stalwart-webui-bin)."
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -ge 1.0 && ver_test "${v}" -lt 1.2.2; then
			ewarn "Upgrading from ${v}: SMTP relay routes that used authUsername and authSecret"
			ewarn "lose those credentials; enter them again in the new 'auth' setting of the route."
			ewarn "The spam filter now decodes QR codes: update the rules to 3.0.5 or later"
			ewarn "(net-mail/stalwart-spam-rules, and spamFilterRulesUrl if it names the file) and"
			ewarn "run a SpamFilterMaintenance task with maintenanceType set to updateRules."
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -ge 1.0 && ver_test "${v}" -lt 1.2.3; then
			ewarn "Upgrading from ${v}: archiveDeletedItemsFor is renamed archiveDeletedEmailsFor"
			ewarn "and applies to email only. Stored settings are kept, but scripts or JSON plans"
			ewarn "that set the old name must be updated."
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -ge 1.0 && ver_test "${v}" -lt 1.2.4; then
			ewarn "Upgrading from ${v}: the emailAlert property of metric alerts is renamed"
			ewarn "channel (existing alerts keep working, JSON that sets the old name must be"
			ewarn "updated). The calendar emailTemplate, alarm template and httpRsvpTemplate"
			ewarn "overrides are removed: emails and the RSVP page use the built-in templates with"
			ewarn "the new branding settings. Tenant, domain and Enterprise logos move to branding"
			ewarn "and are migrated on first start."
			break
		fi
	done
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 1.2.3-r1; then
			elog "The init script now runs Stalwart under supervise-daemon, which restarts it if it"
			elog "crashes (see /etc/conf.d/stalwart). Restart the service once to switch to it:"
			elog "  rc-service stalwart restart"
			break
		fi
	done
	elog "Stalwart is built for the CPU set in your flags (baseline x86-64 by default)."
	elog "For RocksDB's hardware CRC32C and other CPU optimisations, set e.g."
	elog "RUSTFLAGS=\"-C target-cpu=x86-64-v2\" (or native) with a matching -march for"
	elog "this package in /etc/portage/package.env, then rebuild it."
	if use exchange; then
		elog "USE=exchange builds in the Microsoft Exchange protocols (EWS, MAPI over HTTP,"
		elog "ActiveSync, Autodiscover), disabled by default (x:Exchange)."
	fi
	elog "Recovery mode listens on [::]:8080 unless STALWART_RECOVERY_MODE_BIND sets an"
	elog "address (new in 1.2.0)."
	elog "Since 1.2.2, 'rc-service stalwart reload' (SIGHUP) reloads the TLS certificates and"
	elog "settings without a restart, e.g. from an ACME client's deploy hook."
	elog "Stalwart keeps almost all of its configuration in the database."
	elog "/etc/stalwart/config.json only says where the data store is (RocksDB in"
	elog "/var/lib/stalwart by default). It is owned by root, so the data store cannot be"
	elog "changed from the web admin: edit that file instead."
	if ! use rocksdb; then
		ewarn "Built without USE=rocksdb: edit /etc/stalwart/config.json to use one of the"
		ewarn "enabled data stores before starting the service."
	fi
	elog "With an empty database Stalwart creates default listeners on all addresses."
	elog "Follow the initial setup in https://stalw.art/docs/install/linux before"
	elog "exposing it to the Internet. Its log is in /var/log/stalwart/stalwart.log."
}
