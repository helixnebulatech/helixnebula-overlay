# helixnebula overlay

Gentoo ebuild repository maintained by [helixnebulatech](https://github.com/helixnebulatech).
It focuses on hardening and on the Stalwart mail server. Packages work on glibc and musl,
with GCC or LLVM profiles (tested on glibc/GCC and musl/LLVM).

## Packages

| Package | Description |
|---|---|
| `sys-libs/hardened_malloc` | GrapheneOS's hardened memory allocator. `USE=cxx` (default) also replaces C++ `new`/`delete`. |
| `sys-libs/fortify-headers` | jvoisin's `_FORTIFY_SOURCE` implementation, version 3.x (`::gentoo` still has 1.1). Only useful on musl: glibc has its own `_FORTIFY_SOURCE`. |
| `net-mail/stalwart-mail` | Stalwart built from source (Rust), with USE flags for its data stores and cluster coordinators, `jemalloc`, `exchange` and `enterprise`. Overrides the older version in `::gentoo`. |
| `net-mail/stalwart-mail-bin` | Official static binary of Stalwart (built for musl; runs on glibc and musl systems), verified with its Sigstore signature. Alternative to `net-mail/stalwart-mail`. |
| `net-mail/stalwart-cli` | Stalwart's command line tool and interactive console (2.x), built from source. Overrides the older version in `::gentoo`. |
| `www-apps/stalwart-webui-bin` | Stalwart's prebuilt web admin panel, pinned, to serve it from disk. |
| `net-mail/stalwart-spam-rules` | Stalwart's spam filter rules, built from source with upstream's generator, to load them from disk. |

All ebuilds are `~amd64`. Services ship OpenRC init scripts only (no systemd units).

## Usage

```sh
eselect repository add helixnebula git https://github.com/helixnebulatech/helixnebula-overlay.git
emaint sync -r helixnebula
```

Then accept the keywords of the packages you want, for example in
`/etc/portage/package.accept_keywords/helixnebula`:

```
sys-libs/hardened_malloc::helixnebula ~amd64
```

### Licenses

Stalwart's official binary and web panel include code under the proprietary Stalwart
Enterprise License (SELv2), which is inactive without a license key. The source package only
builds that code in with `USE=enterprise` (off by default). Its text is in
`licenses/Stalwart-SELv2`. Portage asks you to accept it, e.g. in `/etc/portage/package.license`:

```
net-mail/stalwart-mail-bin Stalwart-SELv2
www-apps/stalwart-webui-bin Stalwart-SELv2
```

## Verification

- `hardened_malloc`: GrapheneOS signs its tags with an SSH key. `fortify-headers`: the tag is
  PGP-signed by its author. In both cases the GitHub tarball was checked to be identical to the
  signed tree before its hash was pinned in the `Manifest`.
- `stalwart-mail-bin`: checked at build time with `verify-sig` (Sigstore, Stalwart's GitHub
  release workflow as the identity).
- `stalwart-mail`: the source is the commit of the release tag, the same one the Sigstore
  signature of the official binary names. Every crate is checked against `Cargo.lock`.
  Stalwart's forks of `hickory-dns` and `rust-rocksdb` are pinned to the commits in
  `Cargo.lock`; its `rxing` fork is the crates.io release plus one commit, shipped as a patch.
- `stalwart-cli`: the source is the commit of the release tag, the same one named by the GitHub
  build provenance attestations of the official binaries (checked with `gh attestation verify`).
  Every crate is checked against `Cargo.lock`.
- `stalwart-webui-bin`: no upstream signature; the `Manifest` hash matches the one published by
  the GitHub API for the release asset. It is not built from source: its build tools (rolldown,
  Tailwind's engine, lightningcss) come from npm as prebuilt binaries anyway.
- `stalwart-spam-rules`: no upstream signature; built from the release tag's sources.

All ebuilds pass `pkgcheck scan`, except for expected notes: `fortify-headers`,
`stalwart-mail` and `stalwart-cli` override the packages from `::gentoo`, `stalwart-mail` lists
many crates, and `stalwart-webui-bin` installs its zip without unpacking it.

## License

The ebuilds and other files in this repository are distributed under the GNU General Public
License v2 (see `LICENSE`), like the Gentoo repository. Each package keeps its own upstream
license, listed in its ebuild.
