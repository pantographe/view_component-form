# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Added
- Support blocks in `collection_check_boxes` and `collection_radio_buttons`, like Rails (#237)
- Render `country_select` through a `CountrySelectComponent`, when the country_select gem is installed (#256)
- `form_with` test helper takes `model:` and `scope:`, like Rails' `form_with` (#264)
### Changed
- Render `checkbox`, `textarea` and `rich_textarea` through `check_box`, `text_area` and `rich_text_area`, so a builder overriding those changes both spellings (#254)
- Rename the test helpers' top-level `TestView` to `ViewComponent::Form::TestView`, so requiring them no longer clashes with an app's own `TestView`. If you referenced `TestView` directly, use `ViewComponent::Form::TestView` (#263)
- Render a default id on `hint` and `error_message` (`f.field_id(:password, :hint)`, `f.field_id(:password, :error)`) for the field's `aria-describedby`. If you already give that id to an element wrapping them, as Rails' `field_id` documentation does, remove it from the wrapper. To keep the previous HTML, pass `id: nil`; a builder with `skip_default_ids` renders no id either (#265)
### Fixed
- Pass the block of `rich_text_area` to the component, like Rails (#254)
- Don't render the builder's index and namespace as attributes of `date_select`, `datetime_select` and `time_select`, like Rails (#259)
- Render `weekday_select` through its `WeekdaySelectComponent`, which the builder never used (#260)
- Keep the saved value of `rich_textarea`, or its `value:`, over its block, used only when there's no rich text yet, like Rails (#267)
- Leave the builder's options (`object`, `index`…) out of the HTML attributes of `error_message` and `hint` (#255)
- Translate the `label` block argument with its `value:`, and keep a string `"value"` key in the `for` attribute, like Rails (#266)
- Name a `button` after the attribute given as a Symbol (`f.button :draft`), and send a `formmethod:` other than get or post as `_method`, like Rails (#275)

## [0.4.0] - 2026-11-11
### Added
- Support for plain Ruby objects not implementing ActiveModel::Validations (#190)
- Forward keyword arguments in `render_component` to the component (#238)
- Support for Ruby 4.0
### Changed
- Make rich_textarea accept block (#231)
- `form_with` test helper names the form after the object's model, falling back to `:user` (#165)
### Fixed
- Prevent eager loading `test_helpers.rb` from altering `ActionController::Live` behavior (#243)
- Handle `false` form object in `FieldComponent` (#233)
- Fix `TestView` test helper with ActionText on Rails 8.2 (#234)
- Fix `select` with a block (#236)
- Render the `label` block argument as its translation, like Rails (#240)
### Removed
- Drop Ruby 3.2 support (EOL)
- Drop Rails 7.2 support (EOL)
- Drop Rails 8.0 support (EOL)
- Drop view_component 3 (incompatible with Rails 8.1+)

## [0.3.1] - 2026-08-07
### Fixed
- Detect required association validators for `_id` and `_ids` fields (#229)
### Changed
- Remove upper bound for Rails dependencies (#206)

## [0.3.0] - 2025-10-24
### Added
- Support for Rails 8.1
- Support for view_component 4.x
### Removed
- Drop Ruby 3.1 support (EOL March 31, 2025)
- Drop Rails 7.0 support (EOL)
- Drop Rails 7.1 support (EOL)

## [0.2.11] - 2025-04-05
### Fixed
- Fix Rails 8 integration (#189)

## [0.2.10] - 2025-03-17 (yanked)
### Added
- Support for Ruby 3.4 (#186)
### Removed
- Drop Ruby 3.0 support (#186)
- Drop Rails 6.1 support (#186)
### Fixed
- Add `text_area` alias to `textarea` helper to follow Rails 8.0 change (#181)

## [0.2.9] - 2024-11-09
### Added
- Support for Rails 8.0 (#179)
### Fixed
- Fix `object_errors` when `object` is `false` (#173)

## [0.2.8] - 2024-08-20
### Added
- Support for Rails 7.2 (#168)

## [0.2.7] - 2024-07-18
### Added
- Added parent_component configuration for field components (#160)
- Added Ruby 3.3 support (#164)
- Add `lookup_chain` customizability (#162)

### Removed
- Drop Ruby 2.7 support (#164)
- Drop Rails 6.0 support (#164)

## [0.2.6] - 2023-10-11
### Added
- Support for Rails 7.1 (#151)
- Add `element_proc` option to `CollectionCheckBoxesComponent` and `CollectionRadioButtonsComponent` to customize the way the elements will be shown (#142)

## [0.2.5] - 2023-05-01
### Changed
- Split `Form::Builder` into modules, to allow including only some modules instead of inheriting the whole class (#134)
- Using the `Form::Builder` generator now creates the file in `app/helpers` by default, instead of `lib` previously, so that it's autoloaded by Rails without further configuration (#137)
- Support for `view_component` 3.0 (#136, #147)

### Fixed
- Update dependencies (#128)
- Add Ruby 3.2 to CI (#128)
- Fix specs for Rails 7.1 (#128)

## [0.2.4] - 2022-04-27
### Changed
- Add Ruby 3.1 to CI (#123)

### Fixed
- Fix `FileFieldComponent` options for `direct_upload` and `include_hidden` (#122)

## [0.2.3] - 2022-03-24
### Fixed
- Declare empty RichTextAreaComponent if ActionText is not installed, to fix Zeitwerk error (#120)

## [0.2.2] - 2022-03-23
### Changed
- Improve conditional ActionText support (#118)

## [0.2.1] - 2022-03-17
### Added
- Conditional ActionText support (#117)

### Fixed
- Fix broken gem initialization due to missing ViewComponent::Form constant (#114)
- Initialize empty WeekdaySelectComponent if Rails < 7 to fix Zeitwerk error (#115)

## [0.2.0] - 2022-03-02
### Added
- Test BuilderGenerator with generator\_spec (#64)
- Add HintComponent and ErrorMessageComponent (#98)
- Add `validation_context` option to `Form::Builder` (#101)
- Add `validators` helper to `FieldComponent` (#101)
- Add `optional?` and `required?` helpers to `FieldComponent` (#101)
- Add `label_text` helper (#103)
- Add `field_id` helper, backported from Rails 7.0 (#104)
- Add `weekday_select` helper (#105)
- Add README section about supported helpers (#106)
- Setup zeitwerk (#107)
- Add documentation for tests (#108)

## [0.1.3] - 2022-01-11
### Fixed
- Update dependencies for Rails 7.0.0 (#96)
- Bump to Rails 7 in Gemfile.lock (#99)

## [0.1.2] - 2021-12-07
### Added
- Add missing component specs (#75)
- Add missing builder specs for return values (#76)
- Add accurate test cases for all helpers from ActionView::Helpers::FormBuilder
  documentation (#85)

### Changed
- Cross-documented Rails form helpers (#84)
- Made tag_klass optional when inheriting from a component class (#87)
- Improve README: generator, html_class example (#88)
- Make rails version condition used the same way (#92)
- Add rails 7.0 and make rails head works (#94)
- Allow `Base` and `FieldComponent` to support forms without objects (#95)

### Fixed
- Fix `phone_field` helper (#74)
- Fix `datetime_local_field` helper (#76)
- Fix `time_zone_select` helper (#76)
- Resolve Rails 6.1 deprecation on ActiveModel::Errors#keys call (#91)

## [0.1.1] - 2021-09-27

### Changed
- Setup rspec-html-matchers and use it for complex components specs (#65)

### Fixed
- Fix errors methods in `BaseComponent` and `FieldComponent` (#71)

## [0.1.0] - 2021-09-16

### Added
- `FormBuilder`: add `.namespace` method to allow local lookup of components (#54)
- Add basic `ViewComponent::Form::Builder` that can be used in place of Rails' `ActionView::Helpers::FormBuilder` (#1)
- Add all standard FormBuilder helpers provided by Rails, implemented as ViewComponents (#4)
- Add a custom FormBuilder generator (#34)
- Add CHANGELOG (#50)
- Add CI (#2)

[Unreleased]: https://github.com/pantographe/view_component-form/compare/v0.4.0...HEAD
[0.4.0]: https://github.com/pantographe/view_component-form/compare/v0.3.1...v0.4.0
[0.3.1]: https://github.com/pantographe/view_component-form/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/pantographe/view_component-form/compare/v0.2.11...v0.3.0
[0.2.11]: https://github.com/pantographe/view_component-form/compare/v0.2.10...v0.2.11
[0.2.10]: https://github.com/pantographe/view_component-form/compare/v0.2.9...v0.2.10
[0.2.9]: https://github.com/pantographe/view_component-form/compare/v0.2.8...v0.2.9
[0.2.8]: https://github.com/pantographe/view_component-form/compare/v0.2.7...v0.2.8
[0.2.7]: https://github.com/pantographe/view_component-form/compare/v0.2.6...v0.2.7
[0.2.6]: https://github.com/pantographe/view_component-form/compare/v0.2.5...v0.2.6
[0.2.5]: https://github.com/pantographe/view_component-form/compare/v0.2.4...v0.2.5
[0.2.4]: https://github.com/pantographe/view_component-form/compare/v0.2.3...v0.2.4
[0.2.3]: https://github.com/pantographe/view_component-form/compare/v0.2.2...v0.2.3
[0.2.2]: https://github.com/pantographe/view_component-form/compare/v0.2.1...v0.2.2
[0.2.1]: https://github.com/pantographe/view_component-form/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/pantographe/view_component-form/compare/v0.1.3...v0.2.0
[0.1.3]: https://github.com/pantographe/view_component-form/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/pantographe/view_component-form/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/pantographe/view_component-form/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/pantographe/view_component-form/releases/tag/v0.1.0
