# Lookout — GitHub-attention monitor (PRs awaiting review, etc).
#
# Release pipeline delegated to the shared `release.mk` from
# PerpetualBeta/jorvik-release. swiftc project, embedded Sparkle,
# dual-ship (.zip + .pkg).

BUNDLE_NAME      := Lookout
BUNDLE_TYPE      := app
PRODUCT_NAME     := Lookout.app
BUNDLE_ID        := cc.jorviksoftware.Lookout
BUILD_SYSTEM     := swiftc

SWIFT_FRAMEWORKS := Cocoa SwiftUI ServiceManagement Security
SWIFT_SOURCES    := main.swift \
                    LookoutKeychain.swift \
                    LookoutGitHub.swift \
                    LookoutCore.swift \
                    LookoutPanel.swift \
                    LookoutSetup.swift \
                    LookoutSettings.swift \
                    LookoutLog.swift

PACKAGE_TYPE     := zip
ALSO_SHIP_PKG    := true
EMBEDDED_FRAMEWORKS := Sparkle
ENTITLEMENTS     := Lookout.entitlements

include ../jorvik-release/release.mk

# Icon: suite pattern — generate_icon.swift renders the design and runs
# iconutil itself, writing Resources/AppIcon.icns. The .icns is gitignored;
# it is regenerated on every build, so it is reproducible from the script.
# Lookout shipped a 1.3.3 with no icon because its pre-generated .icns
# existed only on the work Mac (KB conventions/gitignored-icon-silent-
# no-icon-release); generating on every build removes that failure class.
.PHONY: icon
icon:
	@echo "→ Generating icon..."
	@swift generate_icon.swift

# Every build — and therefore every release — regenerates the icon first.
build-impl: icon
