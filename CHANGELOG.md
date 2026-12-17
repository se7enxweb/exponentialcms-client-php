# Changelog

## Unreleased

- Updated: CI tests PHP 8.6 as well (8.1, 8.3, 8.5 and 8.6), and the README states the range, PHP 8.1 to 8.6.

## 0.0.2

- Updated: The client is generated from the kernel's extended contract `share/api/exponential-extended.openapi.json`
  (schema `50720e4973cc`, published by se7enxweb/exponential since `d867300022`), every kernel feature set, instead of the core document (schema
  `da5fb4df49c5`). The scripts take `CONTRACT=core|extended`; this client defaults to extended.
- Added: The operations of the editorial, media and access feature sets (drafts, versions, diff, locks, locations,
  translations, approval, scheduling, preview tokens, uploads, image aliases and focal points, access checks) and every
  other kernel feature set of the extended contract.
- Updated: `GET /resolve` takes `urlAlias`; `path` is deprecated and still accepted.
- Updated: `Content` is one object schema instead of an `allOf`, every cacheable GET takes `If-None-Match`, and eztags
  fields carry `<field>_tags`.
- Updated: CI tests PHP 8.1, 8.3 and 8.5, the versions `composer.json` allows (`php ^8.1` since 0.0.1); the 7.4 job
  could never install the package.

## 0.0.1

- Added: The PHP client of the content REST API `/api/content/v1`, generated from the kernel's core contract
  (OpenAPI 3.1, schema da5fb4df49c5) with OpenAPI Generator 7.17.0.
- Added: CI validates the contract, checks that the generated client is current and builds it; the Contract workflow
  regenerates it from the kernel's current contract and opens a pull request.
