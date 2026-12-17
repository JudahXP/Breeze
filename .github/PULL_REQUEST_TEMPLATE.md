## Change and motivation

What does this fix or enable? Link the relevant issue and show a small example.

## Verification

List platforms and targets tested. Explain skipped checks.

- [ ] Ran `./brz fmt` on changed Breeze files and verified `./brz fmt --check .`.
- [ ] Reviewed `./brz lint .` and ran `./brz test`.
- [ ] Ran `./bootstrap/build.sh` and confirmed Stage 2 and 3 binaries and IR match.
- [ ] Added regression coverage and updated relevant documentation.
