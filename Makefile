.PHONY: all clean get build watch test analyze format fix run

# Default task: Get dependencies, generate code, and run tests
all: get build analyze test

# Run the app
run:
	flutter run

# Clean project and build files
clean:
	flutter clean
	rm -rf lib/**/*.g.dart

# Get flutter dependencies
get:
	flutter pub get

# Generate Riverpod / JsonSerializable code once
build:
	dart run build_runner build --delete-conflicting-outputs

# Watch for file changes and generate code automatically
watch:
	dart run build_runner watch --delete-exit-if-changed --delete-conflicting-outputs

# Run unit and widget tests
test:
	flutter test

# Run static analysis
analyze:
	flutter analyze

# Format code
format:
	dart format .

# Check if code is formatted (used in CI)
format-check:
	dart format --set-exit-if-changed .

# Automatically fix lint issues where possible
fix:
	dart fix --apply
