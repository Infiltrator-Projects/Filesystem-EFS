# Filesystem-EFS

## Offline engineering handbook

The [SGI EFS handbook](docs/EFS.pdf) explores **Cylinder groups and packed extents**. Its 39 pages include a worked image, annotated source, field tables, I/O traces, recovery exercises and a linked index.

The lab pins the provider source at [c91e8a890720](https://github.com/Infiltrator-Projects/Filesystem-EFS/tree/c91e8a8907201fbafcde9e67b5c7263bc0cb4132). It exercises the stated geometry. The project’s qualification limits still apply.

Save the original PDF and extract the attached `workshop.zip`. With the Linux development tools listed in the lab, run these commands from the checkout root using a fresh study directory.

```sh
mkdir study
pdfdetach -save 1 -o study/workshop.zip docs/EFS.pdf
cd study
unzip -q workshop.zip
sh run.sh
python3 construct.py empty
python3 construct.py example
cmp example.img specimen.img
```

The Python constructors use the recorded sector placements for this example. The separate compiled exercise calculates the layout through the formatter. Both work on new regular files without network access. See `START.txt` and `ORIGIN` in the attachment for prerequisites and source revisions.

## Mandatory original operating-system compatibility

**Modern implementation; original filesystem behaviour; complete native compatibility.** This is a binding engineering requirement for this provider, not a claim that qualification is already complete.

- The authoritative target is the original on-disk format and the original operating system(s) for each supported historical version and variant. Use original specifications, manuals, reference implementations and observed original-system behaviour; a modern driver or utility is an independent oracle, not a substitute for the original system.
- Media created or modified by the Common V2 provider must be recognised and usable by the original system, and original-system media must be usable by the provider. Verify bidirectional creation, reading, writing, modification, remounting and native checking/repair wherever applicable. For non-file formats, apply the equivalent native lifecycle and semantics.
- Preserve native signatures, structures, allocation rules, metadata, names, limits, feature flags, ordering, recovery semantics and variant boundaries. Implement every applicable original feature; do not invent unsupported features or silently substitute another format. Default to the original-compatible profile; later legitimate native variants must be explicitly selected where necessary.
- Better algorithms, caching, memory management, indexing, allocation and defragmentation are encouraged only when their externally observable behaviour and resulting media remain fully compatible. No private on-disk journals, reserved-field markers, proprietary extensions or modernised format semantics. Do not consume reserved space contrary to original rules.
- The production implementation remains the canonical Common V2 shared object; no kernel VFS/FUSE, external formatter or alternate production engine may substitute for it. External implementations may be used as independent test oracles only.
- Qualification must include original-system interoperability on genuine hardware or an authentic original OS running in emulation/virtualisation, including both media origins, native limits and variants, and applicable native recovery/maintenance. Record OS/version, geometry, exact source revision, operations, evidence and limitations. Modern-tool exchange, internal tests, packaging, and publication are separate evidence; none alone establishes original-system parity. Never weaken tests or report unsupported operations as successful.
- Treat any discovered incompatibility as a defect, even after a stable release. Keep implementation completion, original-system interoperability and release status distinct; explicitly record unverified scope and do not claim full compatibility before it is demonstrated.


Independent SGI Extent File System provider for Common V2, distinct from XFS. Hosted and import-free freestanding source supports original clean media reading, conventional native formatting, namespace mutation, allocation maps and defragmentation. Ordinary SGI EFS media are writable through the native dirty-superblock protocol: the dirty state is durable before home metadata changes, the replica is cleaned before the primary, and interrupted allocation state is rebuilt from validated inode ownership only after the complete namespace graph proves coherent. FORMAT places cylinder groups immediately after the native bitmap and creates no private journal, reserved gap or hidden provider namespace. Previously released provider-journalled media remain readable, writable and recoverable for backward compatibility; that historical extension is no longer created. Growth Defrag on standard media leaves a contiguous run of free blocks after each non-empty file, rounding ten percent of its allocated data blocks up to the next block. The planner excludes those blocks from every other relocation and indirect block placement until verification finishes. The space remains available for later ordinary SGI allocations. Legacy volumes with reservation owners retain their original persistent reservation and consumption behaviour.

Publication requires successful exact-revision CI, independent foreign-media evidence, portable package verification and native installer reconstruction. Qualification and release claims depend on exact executed evidence.

Published release: [v0.1.16](https://github.com/Infiltrator-Projects/Filesystem-EFS/releases/tag/v0.1.16). Publication does not establish qualification of later main-branch changes.

## Technical documentation

- [Engineering reference (PDF)](docs/EFS.pdf)
- [Technical reference (Markdown)](docs/EFS-TECHNICAL-REFERENCE.md)
- [PDF stream source](docs/EFS.pdfstreams) (plain text)
- [Native design and historical baseline](native/filesystems/efs/DESIGN.md)
- [Migration and current source status](MIGRATION_STATUS.md)
- [Project philosophy](docs/PHILOSOPHY.md)
- [Common ABI](https://github.com/Infiltrator-Projects/Libraries)

Source operations, actual runtime masks and exact qualification evidence govern current support. The prior manuals are preserved in the PDF's historical appendices. Target installation: `/System/Libraries/Filesystems/EFS.so` and `/System/Resources/Manuals/Filesystems/EFS.pdf`; the release workflow qualifies the exact portable and source-built installed bytes before publication.

The independent interoperability workflow uses a hash-pinned Rusty Backup CLI release solely as a test oracle: foreign formatted media are read through Common V2, and provider formatted media are independently checked and extracted. No oracle binary or invocation is part of production code or installation.

Streaming extension preserves existing extents and publishes only the new allocation, indirect extent tables, inode size and any partial EOF block through the active native transaction. Larger native cylinder groups permit the full-sized heterogeneous consumer corpus to relocate files larger than 32 MiB.

The release gate also builds the actual Defragmenter consumer at its pinned provider-profile revision and tests the extracted candidate package with the full production corpus, standard and growth relocation, independent payload/physical allocation verification and cold recovery. It does not introduce any EFS-specific consumer implementation.
