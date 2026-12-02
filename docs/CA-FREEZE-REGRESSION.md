# CA-FREEZE-REGRESSION

R1: baseline 69ca1074eaa1 (lighting), excludes VFX, premium enemies, premium hazards, rope changes and subsequent freeze patches. Existing legacy combat.webp corruption remains fixed independently. No save format change. Full advanced version preserved in backup/freeze-004-20261202 (fcd059430a4b). This is a diagnostic candidate, not a verified stable release.

Test: walk through Ato II, x~1086, until x>=1300. If successful, bisect the excluded changes: VFX + enemies first, then hazards and rope separately. If still freezing, bisect earlier history: before lighting and parallax (063f9982c541), then before premium tiles (e437691ecfe3). Record actual device outcome before further merges.
