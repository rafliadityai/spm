# Starparts SPORT XR EVO / SPORT XR EVO EST Mapping Fix

## Scope

This is a targeted follow-up patch for the website catalog sync after the V3 SAP mapping patch.
It changes only:

- `includes/ecommerce.php`

No AIStarparts API file, checkout calculation, discounts, VAT, stock logic, payment flow, SAP order flow, provider/model setting, or database schema is changed.

## Findings from the supplied database snapshots

- The website already has the parent product `Sport XR Evo` (`products.id = 23`, slug `sport-xr-evo`). It does not need a second parent record for EST in this patch.
- SAP has four relevant SKUs for two duplicated sizes:
  - `N33456`: 80/80-14 SPORT XR EVO (regular)
  - `N45456`: 80/80-14 SPORT XR EVO EST
  - `N34456`: 90/80-14 SPORT XR EVO (regular)
  - `N46456`: 90/80-14 SPORT XR EVO EST
- All four share SAP pattern `SPORTXREVO`, type `TL`, and sub-group `BL REG`. The previous sync grouped only by size/type/sub-group, so regular and EST became ambiguous for 80/80-14 and 90/80-14.
- `website-catalog.php` already returns SAP item name, pattern, type, price fields and active status for active SAP products. No API patch is needed for these rows.

## Fix

For the existing Sport XR Evo page only, split the grouping by the explicit `EST` suffix in the SAP item name. Variant labels become:

- `80/80-14`
- `80/80-14 EST`
- `90/80-14`
- `90/80-14 EST`

Duplicate candidates within the same edition remain ambiguous. Other FDR products retain the existing matching behavior.

## Install

1. Back up the current `includes/ecommerce.php`.
2. Upload `WEBSITE/includes/ecommerce.php` to the website document root at `includes/ecommerce.php`.
3. Run **Ecommerce & Integrasi → Sinkronkan Semua Katalog Otomatis** once.
4. In the preview, confirm that Sport XR Evo 80/80-14 and 90/80-14 no longer appear as ambiguous and that the four ItemCodes above are assigned to product 23.
5. Apply the sync only after reviewing the preview.

No SQL migration is required. The existing unique key on `sap_item_code` is retained; upsert will reactivate the two regular variants and add the two EST variants.

## Stock note

In the supplied AIStarparts SQL snapshot (5 December 2026), `N45456` and `N46456` were active SAP products with positive HET values, but stock was `0`. The website should therefore receive their public price fields but should continue to show the correct unavailable/out-of-stock status according to the existing stock feed. Do not invent or force stock.

## Validation performed

- PHP syntax lint on the patched `includes/ecommerce.php`.
- Focused regression test: regular + EST rows map to four unique labels.
- Guard test: duplicate candidates within the same edition remain ambiguous.
- Diff review confirms only the SPORT XR EVO candidate grouping and its label logic changed.

A live-host sync/API transaction was not executed from this environment.
