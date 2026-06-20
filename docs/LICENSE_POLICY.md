# License Policy

## Allowed Licenses (Permissive)

These licenses are safe for both open-source and commercial use:

| License | Notes |
|---------|-------|
| MIT | Most permissive, minimal restrictions |
| Apache-2.0 | Similar to MIT, with patent protection |
| BSD-2-Clause | Very permissive |
| BSD-3-Clause | Very permissive |
| ISC | Equivalent to MIT |
| Unicode-3.0 | Permissive |
| Zlib | Permissive |
| MPL-2.0 | File-level copyleft, OK for proprietary |

## Prohibited Licenses (Copyleft/Viral)

**NEVER use these in commercial projects:**

| License | Reason |
|---------|--------|
| GPL-2.0 | Viral — entire project must be GPL |
| GPL-3.0 | Viral — entire project must be GPL |
| AGPL-3.0 | Viral — even for SaaS/network use |
| SSPL-1.0 | Extremely restrictive (MongoDB) |
| EUPL | Copyleft, incompatible with some licenses |

## Caution Licenses

| License | Notes |
|---------|-------|
| LGPL-2.1 | Requires dynamic linking (hard in Rust) |
| LGPL-3.0 | Requires dynamic linking (hard in Rust) |

**Recommendation:** AVOID LGPL in Rust projects due to static linking.

## Dependency Validation Process

### Before `cargo add <crate>`:

1. **Check license:**
   ```bash
   cargo search <crate>
   # Visit crates.io page
   ```

2. **Verify compatibility:**
   - Is license in "Allowed" list?
   - If copyleft → STOP, ask owner

3. **Add to project:**
   ```bash
   cargo add <crate>
   ```

4. **Validate:**
   ```bash
   cargo deny check licenses
   cargo audit
   ```

5. **Update notices:**
   ```bash
   ./scripts/generate_third_party_notices.sh
   ```

## Automated Checks

CI runs automatically:
```yaml
- cargo deny check licenses
- cargo audit
```

## Third-Party Notices

All dependencies must be listed in `THIRD_PARTY_NOTICES.md` with:
- Crate name
- License
- Copyright notice (if required)

## Questions?

If unsure about a license:
1. Check `cargo-deny` output
2. Consult `smith-security` agent
3. Ask project owner