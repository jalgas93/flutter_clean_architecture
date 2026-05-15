BLUE="\033[1;34m"
END_BLUE="\033[0m"
GREEN="\033[1;32m"
END_GREEN="\033[0m"
ENABLE_CHUCKER=--dart-define ENABLE_CHUCKER=true

localizations:
	@echo ${BLUE}"Generating localizations..."${END_BLUE}
	fvm flutter pub global run intl_utils:generate

clean:
	fvm flutter clean
prepare:
	$(MAKE) clean
	fvm flutter pub get
	$(MAKE) routes
	$(MAKE) localizations
routes:
	@echo ${BLUE}"Building routes..."${END_BLUE}
	fvm dart run build_runner build --delete-conflicting-outputs
runner-clean:
	@echo ${BLUE}"Cleaning build_runner artifacts..."${END_BLUE}
	fvm dart run build_runner clean
apk:
	@echo ${BLUE}"Building APK..."${END_BLUE}
	fvm flutter build apk --split-per-abi --no-shrink --obfuscate --split-debug-info=./debug-info
aab:
	@echo ${BLUE}"Building App Bundle..."${END_BLUE}
	fvm flutter build appbundle --obfuscate --split-debug-info=./debug-info
ios:
	@echo ${BLUE}"Building iOS app..."${END_BLUE}
	fvm flutter build ios --obfuscate --split-debug-info=./debug-info
apk-release:
	@echo ${BLUE}"Building APK..."${END_BLUE}
	fvm flutter build apk --split-per-abi --no-shrink --obfuscate --split-debug-info=./debug-info  --release
aab-release:
	@echo ${BLUE}"Building App Bundle..."${END_BLUE}
	fvm flutter build appbundle --obfuscate --split-debug-info=./debug-info  --release --build-number $(BUILD_NUMBER)
ios-release:
	@echo ${BLUE}"Building iOS app..."${END_BLUE}
	fvm flutter build ipa --obfuscate --split-debug-info=./debug-info --release
apk-release-chucker:
	@echo ${BLUE}"Building APK..."${END_BLUE}
	fvm flutter build apk --split-per-abi --no-shrink --obfuscate --split-debug-info=./debug-info --release ${ENABLE_CHUCKER}
aab-release-chucker:
	@echo ${BLUE}"Building App Bundle..."${END_BLUE}
	fvm flutter build appbundle --obfuscate --split-debug-info=./debug-info --release ${ENABLE_CHUCKER}
ios-release-chucker:
	@echo ${BLUE}"Building iOS app with Chucker..."${END_BLUE}
	fvm flutter build ipa --obfuscate --split-debug-info=./debug-info --release ${ENABLE_CHUCKER}

.PHONY: test test-cov test-watch
test:
	@echo ${BLUE}"Running Flutter tests..."${END_BLUE}
	fvm flutter test
test-cov:
	@echo ${BLUE}"Running Flutter tests with coverage..."${END_BLUE}
	fvm flutter test --coverage --no-pub
	@echo ${BLUE}"Coverage generated in coverage/lcov.info"${END_BLUE}
test-expand:
	@echo ${BLUE}"Running Flutter tests in expanded mode..."${END_BLUE}
	fvm flutter test -r expanded
