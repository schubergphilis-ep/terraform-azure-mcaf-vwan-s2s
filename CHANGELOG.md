# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.0](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.5.0...v1.0.0) (2026-12-10)


### ⚠ BREAKING CHANGES

* callers passing a string must pass a list, e.g. ["169.254.21.5"].

### 🚀 Features

* accept a list of custom BGP IPs per VPN gateway instance ([#4](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/issues/4)) ([c7a67ec](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/c7a67ec469086cd481fdf511509c97064a857c7b))

## [0.5.0](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.4.0...v0.5.0) (2026-12-09)


### 🚀 Features

* add routing and route map support to VPN gateway connections ([#2](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/issues/2)) ([2848fbf](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/2848fbf9050f27156660a4363ad9ded9bf613450))

## [0.4.0](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.3.0...v0.4.0) (2026-05-08)


### 🚀 Features

* support multiple mappings per NAT rule ([#10](https://github.com/schubergphilis/terraform-azure-mcaf-vwan-s2s/pull/10)) ([a2909c6](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/a2909c6be9135e88315562d778b5324e4b8a9d58))

## [0.3.0](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.2.2...v0.3.0) (2026-05-07)


### 🚀 Features

* add VPN Gateway NAT rule support ([#8](https://github.com/schubergphilis/terraform-azure-mcaf-vwan-s2s/pull/8)) ([373b7bd](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/373b7bd4d29c77c978f0ed2479e56a1fc481be9f))

## [0.2.2](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.2.1...v0.2.2) (2025-10-17)


### 🐛 Fixes

* bug: bandwidth_mbps was missing in the main.tf file ([#6](https://github.com/schubergphilis/terraform-azure-mcaf-vwan-s2s/pull/6)) ([fef5d25](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/fef5d254f8e68831bd43725fa60a602d4f8dd160))

## [0.2.1](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.2.0...v0.2.1) (2025-10-10)

## [0.2.0](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/compare/v0.1.0...v0.2.0) (2025-07-07)


### 🚀 Features

* Fix variable references within vpn_link ([#4](https://github.com/schubergphilis/terraform-azure-mcaf-vwan-s2s/pull/4)) ([151e4dd](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/151e4ddf3c10c3193205280506946ab9ce8322b0))
* Fix variable references within vpn_link ([#4](https://github.com/schubergphilis/terraform-azure-mcaf-vwan-s2s/pull/4)) ([151e4dd](https://github.com/schubergphilis-ep/terraform-azure-mcaf-vwan-s2s/commit/151e4ddf3c10c3193205280506946ab9ce8322b0))

## 0.1.0 (2025-01-13)
