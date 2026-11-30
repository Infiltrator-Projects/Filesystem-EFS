# Filesystem-EFS

## Mandatory original operating-system compatibility

**Modern implementation; original filesystem behaviour; complete native compatibility.** This is a binding engineering requirement for this provider, not a claim that qualification is already complete.

- The authoritative target is the original on-disk format and the original operating system(s) for each supported historical version and variant. Use original specifications, manuals, reference implementations and observed original-system behaviour; a modern driver or utility is an independent oracle, not a substitute for the original system.
- Media created or modified by the Common V2 provider must be recognised and usable by the original system, and original-system media must be usable by the provider. Verify bidirectional creation, reading, writing, modification, remounting and native checking/repair wherever applicable. For non-file formats, apply the equivalent native lifecycle and semantics.
- Preserve native signatures, structures, allocation rules, metadata, names, limits, feature flags, ordering, recovery semantics and variant boundaries. Implement every applicable original feature; do not invent unsupported features or silently substitute another format. Default to the original-compatible profile; later legitimate native variants must be explicitly selected where necessary.
- Better algorithms, caching, memory management, indexing, allocation and defragmentation are encouraged only when their externally observable behaviour and resulting media remain fully compatible. No private on-disk journals, reserved-field markers, proprietary extensions or modernised format semantics. Do not consume reserved space contrary to original rules.
- The production implementation remains the canonical Common V2 shared object; no kernel VFS/FUSE, external formatter or alternate production engine may substitute for it. External implementations may be used as independent test oracles only.
- Qualification must include original-system interoperability on genuine hardware or an authentic original OS running in emulation/virtualisation, including both media origins, native limits and variants, and applicable native recovery/maintenance. Record OS/version, geometry, exact source revision, operations, evidence and limitations. Modern-tool exchange, internal tests, packaging, and publication are separate evidence; none alone establishes original-system parity. Never weaken tests or report unsupported operations as successful.
- Treat any discovered incompatibility as a defect, even after a stable release. Keep implementation completion, original-system interoperability and release status distinct; explicitly record unverified scope and do not claim full compatibility before it is demonstrated.


Independent SGI Extent File System provider for Common V2, distinct from XFS. Hosted and import-free freestanding source supports original clean media reading and native journalled formatting, namespace mutation, allocation maps and defragmentation. The private journal is a provider-defined extension used on provider-formatted media, not an original SGI EFS feature. Foreign media are not writable through this profile. Growth policy 10 now creates native, physically adjacent allocation-owner files in a protected directory, validates their ownership and exposes their actual allocated blocks as RESERVED. Append and zero-extension consume the adjacent native reserve in place, transferring blocks between inodes in one transaction. Small overwrites preserve the reserve. Shrinks, oversized overwrites or growth beyond the reserved range use ordinary atomic copy-on-write and release the old reserve. The relocation and reserve-consumption interruption matrix checks both 512-byte and 4096-byte sectors, all observed write/flush boundaries, torn and uncertain writes, exact old/new physical maps and payloads, and refusal of a corrupt redo payload before home writes. Publication requires successful exact-revision CI, independent foreign-media evidence, portable package verification and native installer reconstruction. Qualification and release claims depend on exact executed evidence.

Published release: [v0.1.16](https://github.com/Infiltrator-Projects/Filesystem-EFS/releases/tag/v0.1.16). Publication does not establish qualification of later main-branch changes.

## Technical documentation

- [Engineering reference (PDF)](docs/EFS.pdf)
- [Technical reference (Markdown)](docs/EFS-TECHNICAL-REFERENCE.md)
- [PDF stream source](docs/EFS.pdfstreams) (plain text)
- [Native design and historical baseline](native/filesystems/efs/DESIGN.md)
- [Migration and current source status](MIGRATION_STATUS.md)
- [Project philosophy](docs/PHILOSOPHY.md)
- [Common ABI](https://github.com/Infiltrator-Projects/Libraries)

Source operations, actual runtime masks and exact qualification evidence govern current support. The prior manuals are preserved in the PDF's historical appendices. Target installation: `/System/Filesystems/EFS.so` and `/System/Resources/Documentation/Filesystem-EFS.pdf`; the release workflow qualifies the exact portable and source-built installed bytes before publication.

The independent interoperability workflow uses a hash-pinned Rusty Backup CLI release solely as a test oracle: foreign formatted media are read through Common V2, and provider formatted media are independently checked and extracted. No oracle binary or invocation is part of production code or installation.

Streaming extension preserves existing extents and publishes only the new allocation, indirect extent tables, inode size and any partial EOF block through the redo transaction. Larger native cylinder groups permit the full-sized heterogeneous consumer corpus to relocate files larger than 32 MiB.

The release gate also builds the actual Defragmenter consumer at its pinned provider-profile revision and tests the extracted candidate package with the full production corpus, standard and growth relocation, independent payload/physical allocation verification and cold recovery. It does not introduce any EFS-specific consumer implementation.
