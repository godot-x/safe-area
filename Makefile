# ============================================================================
# GodotX Safe Area - Packaging
# ============================================================================

PACKAGE_NAME = godotx_safe_area

.PHONY: help package clean

help:
	@echo "make package  - Create distribution package ($(PACKAGE_NAME).zip)"
	@echo "make clean    - Remove build artifacts"

package:
	@echo "→ Creating package directory..."
	@rm -rf $(PACKAGE_NAME)
	@mkdir -p $(PACKAGE_NAME)
	@echo "→ Copying addon..."
	@cp -a addons $(PACKAGE_NAME)/
	@echo "→ Copying license and readme..."
	@cp -a LICENSE $(PACKAGE_NAME)/addons/$(PACKAGE_NAME)/
	@cp -a README.md $(PACKAGE_NAME)/addons/$(PACKAGE_NAME)/
	@echo "→ Creating zip archive..."
	@rm -f $(PACKAGE_NAME).zip
	@zip -ry $(PACKAGE_NAME).zip $(PACKAGE_NAME)
	@echo "✓ Package created: $(PACKAGE_NAME).zip"

clean:
	@rm -rf $(PACKAGE_NAME) $(PACKAGE_NAME).zip
