# Graph Report - bw-device_preview_plus  (2026-12-25)

## Corpus Check
- 66 files · ~17,318 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 16 file(s) not represented in the graph (top: .xml 7, (none) 6, .properties 2)

## Summary
- 696 nodes · 864 edges · 49 communities (41 shown, 8 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `2f547d7e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- device_preview.dart
- cepview_phones.dart
- search_field.dart
- cepview_devices.dart
- _
- locales.dart
- store.dart
- device_preview_plus.dart
- dependencies
- device_model.dart
- secrets
- package.json
- target_platform_icon.dart
- example/pubspec.yaml
- DevicePreviewStore
- state.dart
- small.dart
- bug-report.yml
- accessibility.dart
- feature-request.yml
- DevicePreviewStorage
- extends
- manifest.json
- scheduled.yml
- preferences_web.dart
- file_io.dart
- StatelessWidget
- package:flutter/material.dart
- package:device_preview_plus/src/state/state.dart
- preferences_io.dart
- device.dart
- tool_panel.dart
- locale.dart
- pull-request.yml
- pull-request-target.yml
- FUNDING.yml
- file_mock.dart
- preferences_mock.dart
- README.md
- analysis_options.yaml
- example/analysis_options.yaml
- MainActivity.kt
- example
- default_locales.dart

## God Nodes (most connected - your core abstractions)
1. `DevicePreviewStore` - 37 edges
2. `_` - 35 edges
3. `DevicePreviewStorage` - 10 edges
4. `dependencies` - 10 edges
5. `extends` - 9 edges
6. `DevicePreviewData` - 8 edges
7. `dev_dependencies` - 6 edges
8. `body` - 5 edges
9. `body` - 5 edges
10. `on` - 5 edges

## Surprising Connections (you probably didn't know these)
- `DevicePreviewState` --configures--> `freezed`  [EXTRACTED]
  lib/src/state/state.dart → pubspec.yaml
- `DevicePreviewData` --configures--> `freezed`  [EXTRACTED]
  lib/src/state/state.dart → pubspec.yaml
- `CustomDeviceInfoData` --configures--> `freezed`  [EXTRACTED]
  lib/src/state/state.dart → pubspec.yaml
- `DevicePreviewSettingsData` --configures--> `freezed`  [EXTRACTED]
  lib/src/state/state.dart → pubspec.yaml
- `build` --references--> `DevicePreviewStore`  [EXTRACTED]
  lib/src/views/small.dart → lib/src/state/store.dart

## Import Cycles
- None detected.

## Communities (49 total, 8 thin omitted)

### Community 0 - "device_preview.dart"
Cohesion: 0.04
Nodes (31): appBuilder, _appKey, availableLocales, backgroundColor, build, builder, _buildPreview, createState (+23 more)

### Community 1 - "cepview_phones.dart"
Cohesion: 0.05
Nodes (40): all, _android, _bezel, CepViewPhones, _Cutout, galaxyA16, galaxyA56, galaxyS24 (+32 more)

### Community 2 - "search_field.dart"
Cohesion: 0.06
Nodes (28): DevicePreview, DevicePreviewWidgetState, build, child, createState, didChangeMetrics, dispose, initState (+20 more)

### Community 3 - "cepview_devices.dart"
Cohesion: 0.06
Nodes (21): all, CepViewDevices, galaxyTabA9, galaxyTabS10Plus, iPadAir11, iPadMini, iPadPro13, pixelTablet (+13 more)

### Community 4 - "_"
Cohesion: 0.07
Nodes (19): _, copyWith, CustomDeviceIdentifier, data, framePainter, frameSize, hashCode, identifier (+11 more)

### Community 5 - "locales.dart"
Cohesion: 0.07
Nodes (16): main, allSupportedLocales, basicLocaleListResolution, code, countryLocales, languageAndCountryLocales, languageAndScriptLocales, languageLocales (+8 more)

### Community 6 - "store.dart"
Cohesion: 0.07
Nodes (18): CustomDeviceInfo, data, _defaultCustomDevice, defaultDevice, devices, enableCustomDevice, initialize, locale (+10 more)

### Community 7 - "device_preview_plus.dart"
Cohesion: 0.07
Nodes (4): bytes, device, DeviceScreenshot, format

### Community 8 - "dependencies"
Cohesion: 0.08
Nodes (25): dependencies, collection, device_frame_plus, flutter, flutter_localizations, freezed_annotation, json_annotation, provider (+17 more)

### Community 9 - "device_model.dart"
Cohesion: 0.11
Nodes (18): buildCustomDeviceTiles, customDevice, formKey, max, min, _openDeviceSizeAdjustDialog, showDialog, _allDeviceTypes (+10 more)

### Community 10 - "secrets"
Cohesion: 0.09
Nodes (21): concurrency, cancel-in-progress, group, secrets, uses, with, jobs, flutter-package (+13 more)

### Community 11 - "package.json"
Cohesion: 0.12
Nodes (20): author, description, devDependencies, conventional-changelog-conventionalcommits@9.3.1, semantic-release@25.0.9, @semantic-release/changelog@7.0.0, @semantic-release/git@11.0.1, semantic-release-pub@0.13.12 (+12 more)

### Community 12 - "target_platform_icon.dart"
Cohesion: 0.10
Nodes (14): _PhoneFrame, build, color, DeviceTypeIcon, type, build, color, paint (+6 more)

### Community 13 - "example/pubspec.yaml"
Cohesion: 0.11
Nodes (18): dependencies, cupertino_icons, device_preview_plus, flutter, description, dev_dependencies, flutter_lints, flutter_test (+10 more)

### Community 14 - "DevicePreviewStore"
Cohesion: 0.13
Nodes (14): allLocales, availableDeviceIdentifiers, locale, screenshot, selectDevice, DevicePreviewStateHelperExtensions, DevicePreviewStore, build (+6 more)

### Community 15 - "state.dart"
Cohesion: 0.13
Nodes (14): CustomDeviceInfoData, DevicePreviewBackgroundThemeData, DevicePreviewData, DevicePreviewSettingsData, DevicePreviewState, DevicePreviewToolBarPositionData, DevicePreviewToolBarThemeData, fromJson (+6 more)

### Community 16 - "small.dart"
Cohesion: 0.14
Nodes (11): build, createState, DevicePreviewSmallLayout, _DevicePreviewSmallLayoutState, dispose, menuHeightFactor, onMenuVisibleChanged, scaffoldKey (+3 more)

### Community 17 - "bug-report.yml"
Cohesion: 0.14
Nodes (13): description, label, value, body, attributes, id, type, validations (+5 more)

### Community 18 - "accessibility.dart"
Cohesion: 0.15
Nodes (9): AccessibilitySection, accessibleNavigation, boldText, build, invertColors, textScalingFactor, locale, SystemSection (+1 more)

### Community 19 - "feature-request.yml"
Cohesion: 0.15
Nodes (12): description, label, body, attributes, id, type, validations, description (+4 more)

### Community 20 - "DevicePreviewStorage"
Cohesion: 0.18
Nodes (10): FileDevicePreviewStorage, PreferencesDevicePreviewStorage, PreferencesDevicePreviewStorage, PreferencesDevicePreviewStorage, DevicePreviewStorage, load, NoDevicePreviewStorage, none (+2 more)

### Community 21 - "extends"
Cohesion: 0.17
Nodes (11): github>zeshuaro/renovate-configs, github>zeshuaro/renovate-configs:dart, github>zeshuaro/renovate-configs:flutterIgnorePaths, github>zeshuaro/renovate-configs:flutterVersion, github>zeshuaro/renovate-configs:javascript, github>zeshuaro/renovate-configs:nodeChore, github>zeshuaro/renovate-configs:nodeVersion, github>zeshuaro/renovate-configs:package (+3 more)

### Community 22 - "manifest.json"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 23 - "scheduled.yml"
Cohesion: 0.18
Nodes (10): jobs, scheduled, name, on, schedule, cron, secrets, uses (+2 more)

### Community 24 - "preferences_web.dart"
Cohesion: 0.20
Nodes (7): defaultPreferencesKey, load, preferenceKey, save, _save, _saveData, _saveTask

### Community 25 - "file_io.dart"
Cohesion: 0.20
Nodes (6): filePath, load, save, _save, _saveData, _saveTask

### Community 26 - "StatelessWidget"
Cohesion: 0.22
Nodes (8): BasicApp, build, Home, _BottomToolbar, DeviceTile, _PlatformModelPicker, _TypeSectionHeader, ToolPanel

### Community 27 - "package:flutter/material.dart"
Cohesion: 0.20
Nodes (6): build, CustomPlugin, build, children, title, ToolPanelSection

### Community 28 - "package:device_preview_plus/src/state/state.dart"
Cohesion: 0.22
Nodes (5): FileDevicePreviewStorage, filePath, load, save, asThemeData

### Community 29 - "preferences_io.dart"
Cohesion: 0.22
Nodes (7): defaultPreferencesKey, load, preferenceKey, save, _save, _saveData, _saveTask

### Community 30 - "device.dart"
Cohesion: 0.22
Nodes (5): DeviceSection, frameVisibility, model, orientation, virtualKeyboard

### Community 31 - "tool_panel.dart"
Cohesion: 0.22
Nodes (6): build, isModal, onClose, panelWidth, sections, slivers

### Community 32 - "locale.dart"
Cohesion: 0.29
Nodes (5): build, createState, filter, LocalePicker, LocalePickerState

### Community 33 - "pull-request.yml"
Cohesion: 0.29
Nodes (6): jobs, pull-request, name, on, pull_request, uses

### Community 34 - "pull-request-target.yml"
Cohesion: 0.29
Nodes (6): jobs, pull-request, name, on, pull_request_target, uses

### Community 35 - "FUNDING.yml"
Cohesion: 0.33
Nodes (5): custom, github, ko_fi, liberapay, patreon

### Community 36 - "file_mock.dart"
Cohesion: 0.33
Nodes (4): FileDevicePreviewStorage, filePath, load, save

### Community 37 - "preferences_mock.dart"
Cohesion: 0.33
Nodes (4): defaultPreferencesKey, load, preferenceKey, save

### Community 38 - "README.md"
Cohesion: 0.33
Nodes (5): CepView cihazları, Demo, Getting Started, Limitations, Usage

### Community 39 - "analysis_options.yaml"
Cohesion: 0.50
Nodes (3): analyzer, exclude, include

### Community 40 - "example/analysis_options.yaml"
Cohesion: 0.50
Nodes (3): include, linter, rules

## Knowledge Gaps
- **261 isolated node(s):** `build`, `build`, `main`, `CepViewDevices`, `iPadMini` (+256 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 463 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `DevicePreviewStore` connect `DevicePreviewStore` to `device_preview.dart`, `locale.dart`, `search_field.dart`, `store.dart`, `device_model.dart`, `small.dart`, `accessibility.dart`, `StatelessWidget`, `device.dart`, `tool_panel.dart`?**
  _High betweenness centrality (0.070) - this node is a cross-community bridge._
- **What connects `build`, `build`, `main` to the rest of the system?**
  _261 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `device_preview.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0392156862745098 - nodes in this community are weakly interconnected._
- **Why does `_` connect `_` to `package:flutter/material.dart`, `cepview_devices.dart`, `store.dart`, `state.dart`?**
  _High betweenness centrality (0.065) - this node is a cross-community bridge._
- **Should `cepview_phones.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.04878048780487805 - nodes in this community are weakly interconnected._
- **Why does `DevicePreviewData` connect `state.dart` to `device_preview.dart`, `file_io.dart`, `preferences_io.dart`, `preferences_web.dart`?**
  _High betweenness centrality (0.063) - this node is a cross-community bridge._
- **Should `search_field.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.06116642958748222 - nodes in this community are weakly interconnected._