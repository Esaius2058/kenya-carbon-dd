# Kenya Carbon Due Diligence

Carbon credits only protect forests and pay communities if the projects behind them are real. Checking a Kenyan project today means cross-reading registry PDFs and paying for a site visit, which most buyers and small developers cannot afford.

This project cross-checks Kenyan forestry and land-use carbon projects against registry records and satellite imagery, and produces a plain risk brief with the evidence attached.

**Status:** early prototype (started 30 Nov 2026). Scope is forestry and land-use only.

## Run the database
    docker compose up -d
    psql postgresql://carbon:carbon_dev_only@localhost:5432/carbon_dd -c "\dt"

## Principles
- Every record links to its source.
- No score is published without the evidence behind it.
- Registry terms are checked before any ingestion.
