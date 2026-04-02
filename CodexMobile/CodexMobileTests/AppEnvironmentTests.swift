// FILE: AppEnvironmentTests.swift
// Purpose: Verifies internal-build access rules for subscription-gated app flows.
// Layer: Unit Test
// Exports: AppEnvironmentTests
// Depends on: XCTest, CodexMobile

import XCTest
@testable import CodexMobile

final class AppEnvironmentTests: XCTestCase {
    func testAllowsAutomaticProAccessOnSimulator() {
        XCTAssertTrue(
            AppEnvironment.allowsAutomaticProAccess(
                bundleIdentifier: "com.emanueledipietro.Remodex",
                hasEmbeddedProvisioningProfile: false,
                isSimulator: true
            )
        )
    }

    func testAllowsAutomaticProAccessForDevelopmentProvisionedBuild() {
        XCTAssertTrue(
            AppEnvironment.allowsAutomaticProAccess(
                bundleIdentifier: "com.emanueledipietro.Remodex",
                hasEmbeddedProvisioningProfile: true,
                isSimulator: false
            )
        )
    }

    func testAllowsAutomaticProAccessForCustomOrgBundleIdentifier() {
        XCTAssertTrue(
            AppEnvironment.allowsAutomaticProAccess(
                bundleIdentifier: "com.verygoodplugins.remodex",
                hasEmbeddedProvisioningProfile: false,
                isSimulator: false
            )
        )
    }

    func testKeepsPublicBundleIdentifierStoreGated() {
        XCTAssertFalse(
            AppEnvironment.allowsAutomaticProAccess(
                bundleIdentifier: "com.emanueledipietro.Remodex",
                hasEmbeddedProvisioningProfile: false,
                isSimulator: false
            )
        )
    }
}
