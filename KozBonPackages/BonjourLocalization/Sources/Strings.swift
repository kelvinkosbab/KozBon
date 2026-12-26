// swiftlint:disable file_length

//
//  Strings.swift
//  BonjourLocalization
//
//  Created for the KozBon app.
//

import Foundation

// Type-safe localized string constants for the KozBon app.
// Access strings via nested enums, e.g. `Strings.NavigationTitles.nearbyServices`.
// swiftlint:disable:next type_body_length
public enum Strings {

    // MARK: - Navigation Titles

    public enum NavigationTitles {

        public static var nearbyServices: LocalizedStringResource {
            .init("nav_nearby_services", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var broadcastService: LocalizedStringResource {
            .init("nav_broadcast_service", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var supportedServices: LocalizedStringResource {
            .init("nav_supported_services", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var createTxtRecord: LocalizedStringResource {
            .init("nav_create_txt_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var createServiceType: LocalizedStringResource {
            .init("nav_create_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var editServiceType: LocalizedStringResource {
            .init("nav_edit_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var settings: LocalizedStringResource {
            .init("nav_settings", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Tabs

    public enum Tabs {

        public static var bonjour: LocalizedStringResource {
            .init("tab_bonjour", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var supportedServices: LocalizedStringResource {
            .init("tab_supported_services", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var settings: LocalizedStringResource {
            .init("tab_settings", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chat: LocalizedStringResource {
            .init("tab_chat", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var explore: LocalizedStringResource {
            .init("tab_explore", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Sections

    public enum Sections {

        public static var published: LocalizedStringResource {
            .init("section_published", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var information: LocalizedStringResource {
            .init("section_information", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var ipAddresses: LocalizedStringResource {
            .init("section_ip_addresses", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Header for the service detail section holding when the
        /// service was discovered, first seen, and previously seen.
        public static var discovery: LocalizedStringResource {
            .init("section_discovery", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecords: LocalizedStringResource {
            .init("section_txt_records", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Footer under the TXT records list explaining what they're for.
        public static var txtRecordsFooter: LocalizedStringResource {
            .init("section_txt_records_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceType: LocalizedStringResource {
            .init("section_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var portNumber: LocalizedStringResource {
            .init("section_port_number", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceDomain: LocalizedStringResource {
            .init("section_service_domain", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var customServiceTypes: LocalizedStringResource {
            .init("section_custom_service_types", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var builtinServiceTypes: LocalizedStringResource {
            .init("section_builtin_service_types", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var recordKey: LocalizedStringResource {
            .init("section_record_key", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var recordValue: LocalizedStringResource {
            .init("section_record_value", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceName: LocalizedStringResource {
            .init("section_service_name", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var bonjourType: LocalizedStringResource {
            .init("section_bonjour_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var additionalDetails: LocalizedStringResource {
            .init("section_additional_details", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiContextFooter: LocalizedStringResource {
            .init("section_ai_context_footer", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Detail Rows

    public enum DetailRows {

        /// Wide-layout navigation label pairing a service type with
        /// the host it was discovered on — "AirPlay – Living Room".
        ///
        /// A format string rather than call-site concatenation so
        /// translators can reorder the halves and swap the
        /// separator for one their locale uses.
        public static func serviceTypeAndHost(_ serviceType: String, _ host: String) -> String {
            String(
                format: NSLocalizedString(
                    "detail_service_type_and_host",
                    bundle: Bundle.module,
                    // Without a `value:`, a lookup miss returns the
                    // key — which carries no `%@`, so `String(format:)`
                    // silently drops both halves and the UI shows
                    // "detail_service_type_and_host". A miss is real:
                    // SwiftPM only compiles the catalog from Swift 6.4
                    // on, so every older toolchain takes this path.
                    value: "%1$@ – %2$@",
                    comment: ""
                ),
                serviceType,
                host
            )
        }

        public static var name: LocalizedStringResource {
            .init("detail_name", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var hostname: LocalizedStringResource {
            .init("detail_hostname", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var fullType: LocalizedStringResource {
            .init("detail_full_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var type: LocalizedStringResource {
            .init("detail_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var transportLayer: LocalizedStringResource {
            .init("detail_transport_layer", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var domain: LocalizedStringResource {
            .init("detail_domain", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var protocolInformation: LocalizedStringResource {
            .init("detail_protocol_information", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for when the scan first saw the service, shown
        /// above a date and time on the service detail screen.
        public static var discovered: LocalizedStringResource {
            .init("detail_discovered", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the first time any launch of the app saw the
        /// service, from the saved discovery history.
        public static var firstSeen: LocalizedStringResource {
            .init("detail_first_seen", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the last time an earlier launch of the app
        /// saw the service, from the saved discovery history.
        public static var previouslySeen: LocalizedStringResource {
            .init("detail_previously_seen", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var details: LocalizedStringResource {
            .init("detail_details", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the deduced device type (e.g., "iPhone 15
        /// Pro Max"). Surfaced when `BonjourDeviceIdentifier`
        /// resolves an identification from TXT records or hostname
        /// patterns.
        public static var deviceType: LocalizedStringResource {
            .init("detail_device_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the advertised Bonjour service name. Maps
        /// directly to `NetService.name` — on Apple devices this is
        /// usually the friendly device name from Settings → About →
        /// Name (e.g., "Kelvin's iPhone"), but for some service types
        /// (`_companion-link._tcp`, `_apple-mobdev._tcp`, certain
        /// HomeKit accessories) it's a UUID- or MAC-flavored
        /// identifier. Labelling it "Service Name" instead of the
        /// previous "Device Name" matches Apple's own terminology
        /// and is honest about the cases where the value isn't a
        /// human-readable device name. Always available, so this row
        /// always renders.
        public static var serviceName: LocalizedStringResource {
            .init("detail_service_name", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Buttons

    public enum Buttons {

        public static var create: LocalizedStringResource {
            .init("button_create", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var cancel: LocalizedStringResource {
            .init("button_cancel", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var done: LocalizedStringResource {
            .init("button_done", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var sort: LocalizedStringResource {
            .init("button_sort", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var addTxtRecord: LocalizedStringResource {
            .init("button_add_txt_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var remove: LocalizedStringResource {
            .init("button_remove", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var edit: LocalizedStringResource {
            .init("button_edit", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var delete: LocalizedStringResource {
            .init("button_delete", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Destructive action label for the chat-driven "stop
        /// broadcasting" confirmation dialog.
        public static var stop: LocalizedStringResource {
            .init("button_stop", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var ok: LocalizedStringResource {
            .init("button_ok", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var startScanning: LocalizedStringResource {
            .init("button_start_scanning", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var scanningForServices: LocalizedStringResource {
            .init("loading_scanning_for_services", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var refresh: LocalizedStringResource {
            .init("button_refresh", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var broadcast: LocalizedStringResource {
            .init("button_broadcast", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var createCustomServiceType: LocalizedStringResource {
            .init("button_create_custom_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var broadcastService: LocalizedStringResource {
            .init("button_broadcast_service", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Context Menu Actions

    public enum Actions {

        public static var copyHostname: LocalizedStringResource {
            .init("action_copy_hostname", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyServiceType: LocalizedStringResource {
            .init("action_copy_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyAddress: LocalizedStringResource {
            .init("action_copy_address", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyRecord: LocalizedStringResource {
            .init("action_copy_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyValue: LocalizedStringResource {
            .init("action_copy_value", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyFullType: LocalizedStringResource {
            .init("action_copy_full_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyName: LocalizedStringResource {
            .init("action_copy_name", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyType: LocalizedStringResource {
            .init("action_copy_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyDetails: LocalizedStringResource {
            .init("action_copy_details", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var openNewWindow: LocalizedStringResource {
            .init("action_open_new_window", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Placeholders

    public enum Placeholders {

        public static var selectServiceType: LocalizedStringResource {
            .init("placeholder_select_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var servicePortNumber: LocalizedStringResource {
            .init("placeholder_service_port_number", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceDomain: LocalizedStringResource {
            .init("placeholder_service_domain", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecordKey: LocalizedStringResource {
            .init("placeholder_txt_record_key", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecordValue: LocalizedStringResource {
            .init("placeholder_txt_record_value", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceName: LocalizedStringResource {
            .init("placeholder_service_name", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var typeDefinition: LocalizedStringResource {
            .init("placeholder_type_definition", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var additionalInformation: LocalizedStringResource {
            .init("placeholder_additional_information", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var search: LocalizedStringResource {
            .init("placeholder_search", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Errors

    public enum Errors {

        public static var serviceTypeRequired: LocalizedStringResource {
            .init("error_service_type_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var portNumberRequired: LocalizedStringResource {
            .init("error_port_number_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var domainRequired: LocalizedStringResource {
            .init("error_domain_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtKeyRequired: LocalizedStringResource {
            .init("error_txt_key_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtValueRequired: LocalizedStringResource {
            .init("error_txt_value_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtKeyDuplicate: LocalizedStringResource {
            .init("error_txt_key_duplicate", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var nameRequired: LocalizedStringResource {
            .init("error_name_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var typeRequired: LocalizedStringResource {
            .init("error_type_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var detailsRequired: LocalizedStringResource {
            .init("error_details_required", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var alreadyExists: LocalizedStringResource {
            .init("error_already_exists", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static func portMin(_ value: Int) -> String {
            String(format: NSLocalizedString("error_port_min", bundle: Bundle.module, comment: ""), value)
        }

        public static func portMax(_ value: Int) -> String {
            String(format: NSLocalizedString("error_port_max", bundle: Bundle.module, comment: ""), value)
        }

        public static func publishFailed(_ description: String) -> String {
            String(format: NSLocalizedString("error_publish_failed", bundle: Bundle.module, comment: ""), description)
        }
    }

    // MARK: - Empty States

    public enum EmptyStates {

        public static var noActiveServices: LocalizedStringResource {
            .init("empty_no_active_services", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Title for the Discover-tab empty state shown when the device
        /// isn't on a Wi-Fi or Ethernet network. Bonjour can't traverse
        /// cellular or offline paths, so this surfaces a distinct,
        /// actionable empty state instead of the generic "no services".
        public static var noLocalNetworkTitle: LocalizedStringResource {
            .init("empty_no_local_network_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Description body paired with ``noLocalNetworkTitle``. Explains
        /// why no services are showing and what to do about it.
        public static var noLocalNetworkDescription: LocalizedStringResource {
            .init("empty_no_local_network_description", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var selectService: LocalizedStringResource {
            .init("empty_select_service", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var selectServiceDescription: LocalizedStringResource {
            .init("empty_select_service_description", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var selectServiceType: LocalizedStringResource {
            .init("empty_select_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var selectServiceTypeDescription: LocalizedStringResource {
            .init("empty_select_service_type_description", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static func noFilteredServices(_ filterName: String) -> String {
            String(
                format: NSLocalizedString("empty_no_filtered_services_format", bundle: Bundle.module, comment: ""),
                filterName
            )
        }
    }

    // MARK: - Sort Options

    public enum SortOptions {

        public static var hostNameAsc: LocalizedStringResource {
            .init("sort_host_name_asc", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var hostNameDesc: LocalizedStringResource {
            .init("sort_host_name_desc", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceTypeAsc: LocalizedStringResource {
            .init("sort_service_type_asc", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceTypeDesc: LocalizedStringResource {
            .init("sort_service_type_desc", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var smartHome: LocalizedStringResource {
            .init("sort_smart_home", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var appleDevices: LocalizedStringResource {
            .init("sort_apple_devices", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var mediaAndStreaming: LocalizedStringResource {
            .init("sort_media_and_streaming", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var printersAndScanners: LocalizedStringResource {
            .init("sort_printers_and_scanners", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var remoteAccess: LocalizedStringResource {
            .init("sort_remote_access", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Filters

    public enum Filters {

        /// Menu label for the category-filter button on the Library tab.
        public static var filterByCategory: LocalizedStringResource {
            .init("filter_by_category", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Show all categories" — the default / clear-filter option in
        /// a category filter menu.
        public static var allCategories: LocalizedStringResource {
            .init("filter_all_categories", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Empty-state title shown when an active category filter
        /// produces zero results in the Library tab. Format: "No
        /// services in <category>".
        public static func noServicesInCategory(_ category: String) -> String {
            String(
                format: NSLocalizedString("filter_no_services_in_category", bundle: Bundle.module, comment: ""),
                category
            )
        }

        /// Body text for the Library empty-state when a filter narrows
        /// to zero results — invites the user to clear the filter.
        public static var noServicesInCategoryHint: LocalizedStringResource {
            .init("filter_no_services_in_category_hint", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Alerts

    public enum Alerts {

        public static var scanError: LocalizedStringResource {
            .init("alert_scan_error", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var deleteServiceType: LocalizedStringResource {
            .init("dialog_delete_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Accessibility

    public enum Accessibility {

        public static var create: LocalizedStringResource {
            .init("a11y_create", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var createHint: LocalizedStringResource {
            .init("a11y_create_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var createServiceTypeHint: LocalizedStringResource {
            .init("a11y_create_service_type_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var portNumber: LocalizedStringResource {
            .init("a11y_port_number", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceDomain: LocalizedStringResource {
            .init("a11y_service_domain", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceDomainHint: LocalizedStringResource {
            .init("a11y_service_domain_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var addTxtRecordHint: LocalizedStringResource {
            .init("a11y_add_txt_record_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var editRecordHint: LocalizedStringResource {
            .init("a11y_edit_record_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var longPressCopyAddress: LocalizedStringResource {
            .init("a11y_long_press_copy_address", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var longPressCopyRecord: LocalizedStringResource {
            .init("a11y_long_press_copy_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecordKey: LocalizedStringResource {
            .init("a11y_txt_record_key", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecordKeyHint: LocalizedStringResource {
            .init("a11y_txt_record_key_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecordValue: LocalizedStringResource {
            .init("a11y_txt_record_value", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var txtRecordValueHint: LocalizedStringResource {
            .init("a11y_txt_record_value_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceName: LocalizedStringResource {
            .init("a11y_service_name", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var serviceNameHint: LocalizedStringResource {
            .init("a11y_service_name_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var bonjourType: LocalizedStringResource {
            .init("a11y_bonjour_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var bonjourTypeHint: LocalizedStringResource {
            .init("a11y_bonjour_type_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var additionalDetails: LocalizedStringResource {
            .init("a11y_additional_details", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var additionalDetailsHint: LocalizedStringResource {
            .init("a11y_additional_details_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var selected: LocalizedStringResource {
            .init("a11y_selected", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var notSelected: LocalizedStringResource {
            .init("a11y_not_selected", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var selectServiceTypeHint: LocalizedStringResource {
            .init("a11y_select_service_type_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var editHint: LocalizedStringResource {
            .init("a11y_edit_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var deleteHint: LocalizedStringResource {
            .init("a11y_delete_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static func viewDetails(_ name: String) -> String {
            String(format: NSLocalizedString("a11y_view_details_format", bundle: Bundle.module, comment: ""), name)
        }

        public static func portHint(min: Int, max: Int) -> String {
            String(format: NSLocalizedString("a11y_port_hint_format", bundle: Bundle.module, comment: ""), min, max)
        }

        public static func error(_ message: String) -> String {
            String(format: NSLocalizedString("a11y_error_format", bundle: Bundle.module, comment: ""), message)
        }

        /// VoiceOver hint on the "What's New" navigation row in
        /// the About section — clarifies the destination so
        /// screen-reader users know what tapping the row opens.
        public static var whatsNewHint: LocalizedStringResource {
            .init("a11y_whats_new_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint on the "Source Code on GitHub" row in the
        /// About section — warns that tapping leaves the app.
        public static var sourceCodeHint: LocalizedStringResource {
            .init("a11y_source_code_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver label for a "What's New" section header.
        /// Visually each header renders as just the bare version
        /// number ("4.4") since the page title gives it context;
        /// VoiceOver users navigating by heading get the explicit
        /// "Version 4.4" phrasing instead.
        public static func whatsNewVersionHeader(_ version: String) -> String {
            String(
                format: NSLocalizedString(
                    "a11y_whats_new_version_header_format",
                    bundle: Bundle.module,
                    comment: ""
                ),
                version
            )
        }

        public static func remove(_ name: String) -> String {
            String(format: NSLocalizedString("a11y_remove_format", bundle: Bundle.module, comment: ""), name)
        }

        public static func edit(_ name: String) -> String {
            String(format: NSLocalizedString("a11y_edit_format", bundle: Bundle.module, comment: ""), name)
        }

        public static func delete(_ name: String) -> String {
            String(format: NSLocalizedString("a11y_delete_format", bundle: Bundle.module, comment: ""), name)
        }

        public static func longPressToCopy(_ field: String) -> String {
            String(format: NSLocalizedString("a11y_long_press_copy_format", bundle: Bundle.module, comment: ""), field)
        }

        public static func copyField(_ field: String) -> String {
            String(format: NSLocalizedString("a11y_copy_field_format", bundle: Bundle.module, comment: ""), field)
        }

        public static var copyRecord: LocalizedStringResource {
            .init("a11y_copy_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var copyValueOnly: LocalizedStringResource {
            .init("a11y_copy_value_only", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var editRecord: LocalizedStringResource {
            .init("a11y_edit_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var deleteRecord: LocalizedStringResource {
            .init("a11y_delete_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var deleteTxtRecordHint: LocalizedStringResource {
            .init("a11y_delete_txt_record_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var toggleAIHint: LocalizedStringResource {
            .init("a11y_toggle_ai_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint on each AI backend row. Provider-neutral:
        /// the row's name and subtitle already say which provider it
        /// is, and the China mainland storefront lists only Apple
        /// Intelligence.
        public static var aiBackendPickerHint: LocalizedStringResource {
            .init("a11y_ai_backend_picker_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint for the "Sign in to Claude" button.
        /// Clarifies that the action stores credentials locally in
        /// the Keychain, not on Anthropic's servers (the user might
        /// otherwise assume a server-side login).
        public static var aiCloudSignInHint: LocalizedStringResource {
            .init("a11y_ai_cloud_sign_in_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint for the destructive "Sign out" button on
        /// the cloud-backend row.
        public static var aiCloudSignOutHint: LocalizedStringResource {
            .init("a11y_ai_cloud_sign_out_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint for the "Get an API key at
        /// console.anthropic.com" link in the Claude sign-in
        /// sheet. Tells the user the action will open a web page
        /// in their default browser — important because the link
        /// isn't styled as a standard URL and a screen-reader
        /// user might otherwise expect an in-app navigation.
        public static var aiCloudSignInLearnMoreHint: LocalizedStringResource {
            .init("a11y_ai_cloud_sign_in_learn_more_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Hint for the "Get an API key at aistudio.google.com"
        /// link in the Gemini sign-in sheet.
        public static var aiCloudSignInLearnMoreHintGemini: LocalizedStringResource {
            .init("accessibility_ai_cloud_sign_in_learn_more_hint_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Hint for the "Get an API key at platform.openai.com" link in the
        /// OpenAI sign-in sheet.
        public static var aiCloudSignInLearnMoreHintOpenAI: LocalizedStringResource {
            .init("accessibility_ai_cloud_sign_in_learn_more_hint_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var resetHint: LocalizedStringResource {
            .init("a11y_reset_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Spoken form of the service-type-and-host pairing. Uses the
        /// locale's comma rather than the visible en dash, which
        /// VoiceOver would announce as a symbol and a braille display
        /// would render as literal noise.
        public static func serviceTypeAndHost(_ serviceType: String, _ host: String) -> String {
            String(
                format: NSLocalizedString(
                    "a11y_service_type_and_host_format",
                    bundle: Bundle.module,
                    // See the visible counterpart for why the
                    // fallback has to carry the format itself.
                    value: "%1$@, %2$@",
                    comment: ""
                ),
                serviceType,
                host
            )
        }

        public static var ambientBackgroundHint: LocalizedStringResource {
            .init("a11y_ambient_background_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var formIncompleteHint: LocalizedStringResource {
            .init("a11y_form_incomplete_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static func chatUserMessage(_ content: String) -> String {
            String(format: NSLocalizedString("a11y_chat_user_message_format", bundle: Bundle.module, comment: ""), content)
        }

        public static func chatAssistantMessage(_ content: String) -> String {
            String(format: NSLocalizedString("a11y_chat_assistant_message_format", bundle: Bundle.module, comment: ""), content)
        }

        public static var chatAssistantThinking: LocalizedStringResource {
            .init("a11y_chat_assistant_thinking", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver label for the chat compose `TextField`. A short
        /// noun ("Message") matching Apple's pattern in Mail and
        /// Messages — the visible placeholder ("Ask about your
        /// network…") is *visual* placeholder copy and includes a
        /// trailing ellipsis that reads awkwardly aloud. The
        /// dedicated label gives VoiceOver users a clean noun and
        /// preserves the placeholder's role as a typing hint for
        /// sighted users.
        public static var chatInputLabel: LocalizedStringResource {
            .init("a11y_chat_input_label", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chatInputHint: LocalizedStringResource {
            .init("a11y_chat_input_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chatSendHint: LocalizedStringResource {
            .init("a11y_chat_send_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chatSendDisabledHint: LocalizedStringResource {
            .init("a11y_chat_send_disabled_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint announced on the chat compose surface
        /// (input field and Send button) while the assistant is
        /// streaming a response. Distinct from the empty-input
        /// `chatSendDisabledHint` because the user has *already*
        /// typed and submitted — telling them to "Type a message"
        /// in this state would be misleading.
        public static var chatBusyHint: LocalizedStringResource {
            .init("a11y_chat_busy_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chatStopHint: LocalizedStringResource {
            .init("a11y_chat_stop_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chatClearHistoryHint: LocalizedStringResource {
            .init("a11y_chat_clear_history_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var chatSuggestionHint: LocalizedStringResource {
            .init("a11y_chat_suggestion_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver region label for the scrollable message list on the
        /// Chat tab. Announces "Conversation" when the user swipes into
        /// the scroll view so it reads as a distinct region instead of
        /// an unlabeled collection of message bubbles.
        public static var chatConversation: LocalizedStringResource {
            .init("a11y_chat_conversation", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Open billing" button in
        /// the chat error banner. The button itself reads "Open
        /// billing"; this hint explains where the link goes so a
        /// VoiceOver user knows the tap will leave the app for the
        /// browser.
        public static var chatOpenBillingHint: LocalizedStringResource {
            .init("a11y_chat_error_open_billing_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Sign in again" button
        /// in the chat error banner. Communicates that the tap
        /// opens an in-app sheet (not the browser), so VoiceOver
        /// users aren't surprised by a sheet presentation.
        public static var chatSignInAgainHint: LocalizedStringResource {
            .init("a11y_chat_error_sign_in_again_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Manage plan" button
        /// in the chat error banner. Explains that the tap
        /// leaves the app to open Anthropic's plan-management
        /// console in the browser.
        public static var chatOpenPlansHint: LocalizedStringResource {
            .init("a11y_chat_error_open_plans_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Get a personal access
        /// token" link in the GitHub Models sign-in sheet.
        /// Explains that the tap leaves the app to open GitHub's
        /// personal-access-token settings page in the browser.
        public static var chatOpenGitHubPATHint: LocalizedStringResource {
            .init("a11y_chat_error_open_github_pat_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Check status" button
        /// in the chat error banner. Explains that the tap leaves
        /// the app to open Anthropic's public status page.
        public static var chatOpenStatusPageHint: LocalizedStringResource {
            .init("a11y_chat_error_open_status_page_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Try again" button in
        /// the chat error banner. In-app action — re-sends the
        /// last user message; doesn't leave the app.
        public static var chatTryAgainHint: LocalizedStringResource {
            .init("a11y_chat_error_try_again_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint paired with the "Clear chat" button in
        /// the chat error banner (mounted when the conversation
        /// has exceeded the model's context window). Explains
        /// that the tap discards the conversation history; the
        /// chat tab's toolbar Clear-chat affordance gets a
        /// distinct hint (`chatClearHistoryHint`) because the
        /// destructive intent reads differently when it's
        /// proactive rather than recovery-driven.
        public static var chatErrorClearChatHint: LocalizedStringResource {
            .init("a11y_chat_error_clear_chat_hint", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Guidance

    /// Instructional footer text shown under long-form user-input forms
    /// (create service type, broadcast a service, add a TXT record). The
    /// content is intentionally short — a footnote-sized block of tips
    /// that guides first-time users without crowding the form.
    public enum Guidance {

        /// Best-practice tips for the create-service-type form.
        public static var createServiceType: LocalizedStringResource {
            .init("guidance_create_service_type", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field-level hint for the create-service-type form's Service
        /// name field. Explains that this is the human-readable display
        /// label users see when browsing — distinct from the technical
        /// identifier other apps look up. Surfaced as the section
        /// footer (always visible).
        public static var serviceNameHint: LocalizedStringResource {
            .init("guidance_service_name_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field-level hint for the create-service-type form's Bonjour
        /// type field. Explains that this is the protocol identifier
        /// other devices look up to discover services of this kind, and
        /// that only apps browsing for this exact type will see the
        /// published service. Surfaced as the section footer (always
        /// visible).
        public static var bonjourTypeHint: LocalizedStringResource {
            .init("guidance_bonjour_type_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Explains what TXT records are, when clients read them, and
        /// when it's fine to leave the list empty. Used as the section
        /// footer under the TXT records list on the broadcast form,
        /// and as the form-level guidance on the create-TXT-record
        /// sheet.
        public static var txtRecord: LocalizedStringResource {
            .init("guidance_txt_record", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field-level hint for the broadcast form's Domain field —
        /// explains why `local.` is the default and what custom
        /// domains require. Surfaced as the field's section footer
        /// (always visible) and as a `.help(...)` tooltip on hover
        /// (macOS).
        public static var serviceDomainHint: LocalizedStringResource {
            .init("guidance_service_domain_hint", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field-level hint for the broadcast form's Port field —
        /// explains the safe range for testing and notes that the
        /// value must match the port the user's service actually
        /// listens on. Surfaced as the section footer (always
        /// visible) and as a `.help(...)` tooltip on macOS hover.
        public static var servicePortHint: LocalizedStringResource {
            .init("guidance_service_port_hint", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Settings

    public enum Settings {

        public static var display: LocalizedStringResource {
            .init("settings_display", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var defaultSortOrder: LocalizedStringResource {
            .init("settings_default_sort_order", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiAnalysis: LocalizedStringResource {
            .init("settings_ai_analysis", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiAnalysisEnabled: LocalizedStringResource {
            .init("settings_ai_analysis_enabled", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiAnalysisFooter: LocalizedStringResource {
            .init("settings_ai_analysis_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiUnavailableNotEnabled: LocalizedStringResource {
            .init("settings_ai_unavailable_not_enabled", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiUnavailableModelDownloading: LocalizedStringResource {
            .init("settings_ai_unavailable_model_downloading", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiUnavailableOther: LocalizedStringResource {
            .init("settings_ai_unavailable_other", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiExpertiseLevel: LocalizedStringResource {
            .init("settings_ai_expertise_level", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiBasicSubtitle: LocalizedStringResource {
            .init("settings_ai_basic_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiTechnicalSubtitle: LocalizedStringResource {
            .init("settings_ai_technical_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiResponseLength: LocalizedStringResource {
            .init("settings_ai_response_length", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiResponseLengthBriefSubtitle: LocalizedStringResource {
            .init("settings_ai_response_length_brief_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiResponseLengthStandardSubtitle: LocalizedStringResource {
            .init("settings_ai_response_length_standard_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiResponseLengthThoroughSubtitle: LocalizedStringResource {
            .init("settings_ai_response_length_thorough_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        // MARK: - AI Backend
        //
        // ADR 0005 introduces a pluggable AI backend. The strings
        // below drive the Settings → AI Backend section: a picker
        // between on-device Apple Intelligence and a user-supplied
        // Anthropic Claude account, plus the sign-in sheet and the
        // Claude model picker.

        /// Header for the AI Backend section.
        public static var aiBackendSection: LocalizedStringResource {
            .init("settings_ai_backend_section", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the backend picker.
        public static var aiBackendPickerLabel: LocalizedStringResource {
            .init("settings_ai_backend_picker_label", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Apple Intelligence" — display name for the on-device backend option.
        public static var aiBackendApple: LocalizedStringResource {
            .init("settings_ai_backend_apple", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Anthropic Claude" — display name for the cloud backend option.
        public static var aiBackendAnthropic: LocalizedStringResource {
            .init("settings_ai_backend_anthropic", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "GitHub" — display name for the GitHub Models backend
        /// option in the AI Backend picker.
        public static var aiBackendGitHub: LocalizedStringResource {
            .init("settings_ai_backend_github_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown under the Apple Intelligence option.
        public static var aiBackendAppleSubtitle: LocalizedStringResource {
            .init("settings_ai_backend_apple_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown under the Anthropic Claude option.
        public static var aiBackendAnthropicSubtitle: LocalizedStringResource {
            .init("settings_ai_backend_anthropic_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Gemini Model" — label for the Gemini model picker.
        public static var aiCloudModelPickerLabelGemini: LocalizedStringResource {
            .init("settings_ai_cloud_model_picker_label_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Subtitle for the Gemini Pro tier.
        public static var aiCloudModelGeminiProSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_gemini_pro_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Subtitle for the Gemini Flash tier.
        public static var aiCloudModelGeminiFlashSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_gemini_flash_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Subtitle for the Gemini Flash-Lite tier.
        public static var aiCloudModelGeminiFlashLiteSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_gemini_flash_lite_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "GPT Model" — label for the OpenAI model picker.
        public static var aiCloudModelPickerLabelOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_model_picker_label_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Subtitle for the OpenAI flagship tier.
        public static var aiCloudModelOpenAIFlagshipSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_openai_flagship_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Subtitle for the OpenAI mini tier.
        public static var aiCloudModelOpenAIMiniSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_openai_mini_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Subtitle for the OpenAI nano tier.
        public static var aiCloudModelOpenAINanoSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_openai_nano_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Google Gemini" — display name for the Gemini cloud
        /// backend option.
        public static var aiBackendGemini: LocalizedStringResource {
            .init("settings_ai_backend_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown under the Google Gemini option.
        public static var aiBackendGeminiSubtitle: LocalizedStringResource {
            .init("settings_ai_backend_gemini_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Privacy note shown when Gemini is the selected backend.
        public static var aiBackendGeminiPrivacy: LocalizedStringResource {
            .init("settings_ai_backend_gemini_privacy", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Sign-in button title for Gemini.
        public static var aiCloudSignInGemini: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Sign-in sheet title for Gemini.
        /// Explanatory body in the Gemini sign-in sheet.
        public static var aiCloudSignInPromptGemini: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_prompt_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Placeholder for the Gemini API-key field.
        public static var aiCloudAPIKeyPlaceholderGemini: LocalizedStringResource {
            .init("settings_ai_cloud_api_key_placeholder_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field label for the Gemini API key.
        public static var aiCloudAPIKeyFieldLabelGemini: LocalizedStringResource {
            .init("settings_ai_cloud_api_key_field_label_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Validation message for a key that isn't a Google one.
        public static var aiCloudInvalidKeyGemini: LocalizedStringResource {
            .init("settings_ai_cloud_invalid_key_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Get an API key at aistudio.google.com" link text.
        public static var aiCloudSignInLearnMoreGemini: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_learn_more_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "OpenAI GPT" — display name for the OpenAI cloud backend option.
        public static var aiBackendOpenAI: LocalizedStringResource {
            .init("settings_ai_backend_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown under the OpenAI GPT option.
        public static var aiBackendOpenAISubtitle: LocalizedStringResource {
            .init("settings_ai_backend_openai_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Privacy note shown when OpenAI is the selected backend.
        public static var aiBackendOpenAIPrivacy: LocalizedStringResource {
            .init("settings_ai_backend_openai_privacy", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Sign-in button title for OpenAI.
        public static var aiCloudSignInOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Explanatory body in the OpenAI sign-in sheet. Notes that API
        /// usage is billed separately from a ChatGPT subscription.
        public static var aiCloudSignInPromptOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_prompt_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Placeholder for the OpenAI API-key field.
        public static var aiCloudAPIKeyPlaceholderOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_api_key_placeholder_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field label for the OpenAI API key.
        public static var aiCloudAPIKeyFieldLabelOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_api_key_field_label_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Validation message for a key that isn't an OpenAI one.
        public static var aiCloudInvalidKeyOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_invalid_key_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Get an API key at platform.openai.com" link text.
        public static var aiCloudSignInLearnMoreOpenAI: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_learn_more_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown under the GitHub Models option.
        public static var aiBackendGitHubRetiredTitle: LocalizedStringResource {
            .init("settings_ai_backend_github_retired_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiBackendGitHubRetiredBody: LocalizedStringResource {
            .init("settings_ai_backend_github_retired_body", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aiBackendGitHubRetiredRemoveToken: LocalizedStringResource {
            .init("settings_ai_backend_github_retired_remove_token", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Footer shown when the GitHub backend is selected.
        /// Discloses that network-shape data is sent to GitHub's API.
        /// Footer shown when the Anthropic backend is selected.
        /// Discloses that network-shape data is sent to Anthropic.
        public static var aiCloudFooter: LocalizedStringResource {
            .init("settings_ai_cloud_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Backend-agnostic description of what the AI is
        /// responsible for. Rendered as the first paragraph of
        /// the AI Backend section footer so the user understands
        /// which surfaces the picker affects, regardless of which
        /// backend is selected.
        public static var aiBackendSectionPurpose: LocalizedStringResource {
            .init("settings_ai_backend_section_purpose", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// On-device privacy disclosure rendered as the second
        /// paragraph of the AI Backend section footer when Apple
        /// Intelligence is selected. Pairs with
        /// ``aiBackendSectionPurpose`` so the user gets a
        /// what-it-does + privacy-posture pair regardless of
        /// backend.
        public static var aiBackendApplePrivacy: LocalizedStringResource {
            .init("settings_ai_backend_apple_privacy", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Sign in to Claude" — button label on the AI Backend row
        /// when no API key is configured for Anthropic.
        public static var aiCloudSignIn: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Sign in to GitHub" — button label on the AI Backend
        /// row when no PAT is configured for GitHub.
        /// "Signed in" — status label on the AI Backend row when an
        /// API key is configured for Anthropic.
        public static var aiCloudSignedIn: LocalizedStringResource {
            .init("settings_ai_cloud_signed_in", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Sign out" — destructive button that removes the stored
        /// API key from the device Keychain.
        public static var aiCloudSignOut: LocalizedStringResource {
            .init("settings_ai_cloud_sign_out", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Title for the sign-out confirmation alert, with the
        /// specific provider's display name interpolated (e.g.
        /// "Sign out of Claude?" / "Sign out of GitHub?"). Lets
        /// users distinguish which backend they're confirming
        /// the removal of when both cloud backends are signed in.
        public static func aiCloudSignOutConfirmationTitle(_ providerName: String) -> String {
            String(
                format: NSLocalizedString(
                    "settings_ai_cloud_sign_out_confirmation_format",
                    bundle: Bundle.module,
                    comment: ""
                ),
                providerName
            )
        }

        /// Title of the sign-in sheet (Anthropic variant).
        /// Title of the sign-in sheet for the GitHub Models
        /// backend.
        /// Prompt shown in the sign-in sheet above the API-key field
        /// (Anthropic variant).
        public static var aiCloudSignInPrompt: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_prompt", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Prompt body for the GitHub Models sign-in sheet.
        public static var aiCloudSignInPromptGitHub: LocalizedStringResource {
            .init("aicloud_sign_in_body_github", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Placeholder text in the API-key text field. Shows the
        /// `sk-ant-…` prefix users see on Anthropic's console.
        public static var aiCloudAPIKeyPlaceholder: LocalizedStringResource {
            .init("settings_ai_cloud_api_key_placeholder", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Placeholder text for the GitHub PAT field.
        public static var aiCloudAPIKeyPlaceholderGitHub: LocalizedStringResource {
            .init("aicloud_sign_in_field_placeholder_github", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field label for the API-key text field (used as the
        /// `LabeledContent` label and the accessibility label).
        public static var aiCloudAPIKeyFieldLabel: LocalizedStringResource {
            .init("settings_ai_cloud_api_key_field_label", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Field label for the GitHub PAT input.
        public static var aiCloudAPIKeyFieldLabelGitHub: LocalizedStringResource {
            .init("aicloud_sign_in_field_label_github", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Save" — sheet's primary button when an API key is present.
        public static var aiCloudSignInSave: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_save", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Get an API key" — link below the field that opens
        /// `console.anthropic.com/settings/keys`.
        public static var aiCloudSignInLearnMore: LocalizedStringResource {
            .init("settings_ai_cloud_sign_in_learn_more", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Get a personal access token" — link below the GitHub
        /// PAT field that opens `github.com/settings/tokens`.
        public static var aiCloudSignInLearnMoreGitHub: LocalizedStringResource {
            .init("aicloud_sign_in_get_key_github", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Validation error when the pasted key doesn't start with
        /// the expected Anthropic prefix.
        public static var aiCloudInvalidKey: LocalizedStringResource {
            .init("settings_ai_cloud_invalid_key", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Validation hint when the pasted GitHub PAT doesn't
        /// start with one of the expected prefixes.
        public static var aiCloudInvalidKeyGitHub: LocalizedStringResource {
            .init("aicloud_sign_in_validation_hint_github", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Claude Model" — row label for the model picker.
        public static var aiCloudModelPickerLabel: LocalizedStringResource {
            .init("settings_ai_cloud_model_picker_label", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Display name for Claude Opus.
        public static var aiCloudModelOpus: LocalizedStringResource {
            .init("settings_ai_cloud_model_opus", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Display name for Claude Sonnet.
        public static var aiCloudModelSonnet: LocalizedStringResource {
            .init("settings_ai_cloud_model_sonnet", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Display name for Claude Haiku.
        public static var aiCloudModelHaiku: LocalizedStringResource {
            .init("settings_ai_cloud_model_haiku", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown beneath the Opus option.
        public static var aiCloudModelOpusSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_opus_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown beneath the Sonnet option.
        public static var aiCloudModelSonnetSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_sonnet_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// One-line description shown beneath the Haiku option.
        public static var aiCloudModelHaikuSubtitle: LocalizedStringResource {
            .init("settings_ai_cloud_model_haiku_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var resetToDefaults: LocalizedStringResource {
            .init("settings_reset_to_defaults", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var reset: LocalizedStringResource {
            .init("settings_reset", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var resetConfirmationMessage: LocalizedStringResource {
            .init("settings_reset_confirmation_message", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var displayFooter: LocalizedStringResource {
            .init("settings_display_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var ambientBackground: LocalizedStringResource {
            .init("settings_ambient_background", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var ambientBackgroundFooter: LocalizedStringResource {
            .init("settings_ambient_background_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var usingSiri: LocalizedStringResource {
            .init("settings_using_siri", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var usingSiriFooter: LocalizedStringResource {
            .init("settings_using_siri_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var usingShortcuts: LocalizedStringResource {
            .init("settings_using_shortcuts", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var askSiri: LocalizedStringResource {
            .init("settings_ask_siri", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Quoted Siri phrases the Settings row cycles through. Each
        /// must match a phrase in `KozBonAppShortcuts` and its
        /// translation in `AppShortcuts.xcstrings`, or Siri won't
        /// recognize what the row tells people to say.
        public static var siriPhrases: [LocalizedStringResource] {
            [
                .init("settings_siri_phrase_scan", bundle: .atURL(Bundle.module.bundleURL)),
                .init("settings_siri_phrase_how_many", bundle: .atURL(Bundle.module.bundleURL)),
                .init("settings_siri_phrase_whats_on", bundle: .atURL(Bundle.module.bundleURL)),
                .init("settings_siri_phrase_find_speakers", bundle: .atURL(Bundle.module.bundleURL)),
                .init("settings_siri_phrase_device_online", bundle: .atURL(Bundle.module.bundleURL)),
                .init("settings_siri_phrase_explain", bundle: .atURL(Bundle.module.bundleURL))
            ]
        }

        public static var resetFooter: LocalizedStringResource {
            .init("settings_reset_footer", bundle: .atURL(Bundle.module.bundleURL))
        }

        // MARK: - About

        /// Section header for the About block at the bottom of the
        /// Preferences form — version, build, and similar metadata.
        public static var about: LocalizedStringResource {
            .init("settings_about", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the marketing version
        /// (`CFBundleShortVersionString`, e.g. "4.2").
        public static var version: LocalizedStringResource {
            .init("settings_version", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Row label for the build number (`CFBundleVersion`,
        /// e.g. "114"). Distinct from ``version`` so users can copy
        /// either piece independently and so VoiceOver reads each
        /// row with its own descriptive label.
        /// Row label + navigation title for the "What's New"
        /// release-notes page reached from the About section.
        public static var whatsNew: LocalizedStringResource {
            .init("settings_whats_new", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Caption under the "KozBon on GitHub" row in the About
        /// section, naming the license the source is published under.
        public static var openSourceLicense: LocalizedStringResource {
            .init("settings_open_source_license", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// A "What's New" release summary in the user's language.
        ///
        /// The English summary is itself the catalog key, the same
        /// scheme as `BonjourServiceType.localizedDetail`. Editing a
        /// summary therefore orphans its old translations, and the
        /// page falls back to the new English rather than showing a
        /// translation of text that no longer exists.
        ///
        /// - Parameter english: A `summary` from `ReleaseNotes.all`.
        /// - Returns: The translation, or `english` when the catalog
        ///   has none.
        public static func releaseSummary(_ english: String) -> String {
            String(localized: String.LocalizationValue(english), bundle: .module)
        }
    }

    /// The "Using KozBon with Shortcuts" page pushed from Settings.
    public enum ShortcutsGuide {

        public static var openShortcuts: LocalizedStringResource {
            .init("settings_shortcuts_open", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var ideas: LocalizedStringResource {
            .init("settings_shortcuts_ideas", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var morningTitle: LocalizedStringResource {
            .init("settings_shortcuts_idea_morning_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var morningDetail: LocalizedStringResource {
            .init("settings_shortcuts_idea_morning_detail", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var offlineTitle: LocalizedStringResource {
            .init("settings_shortcuts_idea_offline_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var offlineDetail: LocalizedStringResource {
            .init("settings_shortcuts_idea_offline_detail", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var broadcastTitle: LocalizedStringResource {
            .init("settings_shortcuts_idea_broadcast_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var broadcastDetail: LocalizedStringResource {
            .init("settings_shortcuts_idea_broadcast_detail", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Insights
    //
    // User-facing strings never mention "AI" — the product name for this
    // capability is "Insights". We keep the underlying xcstrings keys
    // prefixed `ai_` / `settings_ai_*` / `button_explain_with_ai` to
    // preserve localizer memory and avoid a churn of xcstrings key
    // renames, but everything the user reads is phrased as "Insights",
    // "Explain", etc.

    public enum Insights {

        public static var explainWithAI: LocalizedStringResource {
            .init("button_explain_with_ai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Learn more" — the Insights capsule and its navigation bar
        /// button on the service and library detail screens.
        public static var learnMore: LocalizedStringResource {
            .init("button_learn_more", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Explain with GPT-4o" — Insights context-menu label
        /// shown when the user has the GitHub backend selected.
        /// "Sign in to Claude" — Insights context-menu CTA when
        /// the Anthropic backend is selected but no API key is
        /// configured. Mirrors the "Enable Apple Intelligence"
        /// affordance for the Apple-Intelligence-disabled state
        /// so the long-press menu always surfaces a useful next
        /// step for the user's chosen backend.
        /// "Sign in to Gemini" — Insights menu row when Gemini is
        /// selected but no key is stored.
        public static var signInToGemini: LocalizedStringResource {
            .init("insights_sign_in_to_gemini", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Sign in to OpenAI" — Insights menu row when OpenAI is selected
        /// but no key is stored.
        public static var signInToOpenAI: LocalizedStringResource {
            .init("insights_sign_in_to_openai", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var signInToClaude: LocalizedStringResource {
            .init("insights_sign_in_to_claude", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// "Sign in to GitHub" — Insights context-menu CTA when
        /// the GitHub backend is selected but no PAT is
        /// configured.
        public static var enableAppleIntelligence: LocalizedStringResource {
            .init("button_enable_apple_intelligence", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var generating: LocalizedStringResource {
            .init("ai_generating", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var basic: LocalizedStringResource {
            .init("ai_expertise_basic", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var technical: LocalizedStringResource {
            .init("ai_expertise_technical", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var responseLengthBrief: LocalizedStringResource {
            .init("ai_response_length_brief", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var responseLengthStandard: LocalizedStringResource {
            .init("ai_response_length_standard", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var responseLengthThorough: LocalizedStringResource {
            .init("ai_response_length_thorough", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Chat

    public enum Chat {

        public static var inputPlaceholder: LocalizedStringResource {
            .init("chat_input_placeholder", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var send: LocalizedStringResource {
            .init("chat_send", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var stop: LocalizedStringResource {
            .init("chat_stop", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var emptyTitle: LocalizedStringResource {
            .init("chat_empty_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var emptySubtitle: LocalizedStringResource {
            .init("chat_empty_subtitle", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var clearHistory: LocalizedStringResource {
            .init("chat_clear_history", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Transient row shown in the chat thread during the
        /// fresh-scan window (see `ChatScanIntentDetector`) — the
        /// ~3 seconds between the user's question and Claude or
        /// Apple Intelligence's first streamed token, while the
        /// app runs a `BonjourOneShotScanner` pass to gather live
        /// network data for the assistant's context block.
        ///
        /// Renders with a leading-to-trailing glow animation so
        /// the chat doesn't look frozen during the scan. Reads
        /// "Scanning network…" in English; localized to match
        /// across all 8 supported locales.
        public static var scanningNetwork: LocalizedStringResource {
            .init("chat_scanning_network", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Headline of the in-tab prompt shown when the user has
        /// selected the Anthropic backend but hasn't signed in.
        /// Mirrors the Settings sign-in sheet's title so the
        /// language stays consistent across surfaces.
        /// Title of the in-tab sign-in prompt when Gemini is the
        /// selected backend.
        public static var signInToGeminiTitle: LocalizedStringResource {
            .init("chat_sign_in_to_gemini_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Body of the in-tab sign-in prompt for Gemini.
        public static var signInToGeminiBody: LocalizedStringResource {
            .init("chat_sign_in_to_gemini_body", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Title of the in-tab sign-in prompt when OpenAI is the selected
        /// backend.
        public static var signInToOpenAITitle: LocalizedStringResource {
            .init("chat_sign_in_to_openai_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Body of the in-tab sign-in prompt for OpenAI.
        public static var signInToOpenAIBody: LocalizedStringResource {
            .init("chat_sign_in_to_openai_body", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var signInToClaudeTitle: LocalizedStringResource {
            .init("chat_sign_in_to_claude_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Body copy on the in-tab Claude-sign-in prompt.
        /// Explains why the chat surface is currently unavailable
        /// and what the user needs to do to unlock it.
        public static var signInToClaudeBody: LocalizedStringResource {
            .init("chat_sign_in_to_claude_body", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Headline of the in-tab prompt shown when the user has
        /// selected the GitHub backend but hasn't signed in.
        /// Body copy on the in-tab GitHub-sign-in prompt.
        public static var suggestion1: LocalizedStringResource {
            .init("chat_suggestion_1", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion2: LocalizedStringResource {
            .init("chat_suggestion_2", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion3: LocalizedStringResource {
            .init("chat_suggestion_3", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion4: LocalizedStringResource {
            .init("chat_suggestion_4", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion5: LocalizedStringResource {
            .init("chat_suggestion_5", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion6: LocalizedStringResource {
            .init("chat_suggestion_6", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion7: LocalizedStringResource {
            .init("chat_suggestion_7", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var suggestion8: LocalizedStringResource {
            .init("chat_suggestion_8", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var errorTooLong: LocalizedStringResource {
            .init("chat_error_too_long", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var errorPromptInjection: LocalizedStringResource {
            .init("chat_error_prompt_injection", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var errorOffTopic: LocalizedStringResource {
            .init("chat_error_off_topic", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Button label paired with the credit-balance error
        /// banner. Tapping the button opens Anthropic's billing
        /// console in the user's browser so they can add credits
        /// to the account whose API key the chat surface is using.
        ///
        /// Only surfaces when an Anthropic chat send fails with
        /// ``AICloudError/creditBalanceTooLow`` — the action is
        /// the user-visible half of that typed-error case.
        public static var openBilling: LocalizedStringResource {
            .init("chat_error_open_billing", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Button label for the invalid-credentials error banner.
        /// Phrased as a sign-in restart, not a fresh sign-in,
        /// because the user previously had a key configured — it
        /// was just rejected. Tapping opens the in-app Anthropic
        /// sign-in sheet so the user can paste a fresh key.
        public static var signInAgain: LocalizedStringResource {
            .init("chat_error_sign_in_again", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Button label for the permission-denied error banner.
        /// Tapping opens Anthropic's plans console where the
        /// user can review which models their tier includes and
        /// upgrade if needed.
        public static var openPlans: LocalizedStringResource {
            .init("chat_error_open_plans", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Button label for the service-overloaded error banner.
        /// Tapping opens Anthropic's public status page so the
        /// user can confirm an outage is wide rather than
        /// something they did.
        public static var openStatusPage: LocalizedStringResource {
            .init("chat_error_open_status_page", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Button label for the network-unavailable error banner.
        /// In-app action — tapping re-sends the last user
        /// message without the user having to re-type it.
        public static var tryAgain: LocalizedStringResource {
            .init("chat_error_try_again", bundle: .atURL(Bundle.module.bundleURL))
        }

        // MARK: - Long-Conversation Banner

        /// Title shown in the chat header banner once the
        /// conversation has accumulated enough transcript that
        /// the on-device model's context budget may be
        /// approaching its ceiling. Phrased as a passive
        /// observation, not an alarm — the model still works,
        /// the user just gets a hint that responses might
        /// degrade.
        public static var longConversationBannerTitle: LocalizedStringResource {
            .init("chat_long_conversation_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Detail shown beneath the banner title. Suggests a
        /// concrete action (clear chat) without being pushy.
        public static var longConversationBannerDetail: LocalizedStringResource {
            .init("chat_long_conversation_detail", bundle: .atURL(Bundle.module.bundleURL))
        }

        // MARK: - Destructive Confirmations
        //
        // Phrasing intentionally uses "Are you sure you want to…?"
        // — a question, not a statement — so the user reads the
        // destructive intent before tapping the red button.

        /// "Are you sure you want to delete the <name> service type?"
        /// shown when the chat assistant drafts a delete via
        /// `prepareDeleteCustomServiceType`.
        public static func confirmDeleteServiceType(_ name: String) -> String {
            String(
                format: NSLocalizedString(
                    "chat_confirm_delete_service_type_format",
                    bundle: Bundle.module,
                    comment: ""
                ),
                name
            )
        }

        /// "Are you sure you want to stop broadcasting <name>?"
        /// shown when the chat assistant drafts a stop via
        /// `prepareStopBroadcast`. The name is the user-given
        /// service name (e.g. "Living Room Speaker"), not the raw
        /// DNS-SD type, so the dialog reads as a sentence about the
        /// thing the user knows by name.
        public static func confirmStopBroadcast(_ name: String) -> String {
            String(
                format: NSLocalizedString(
                    "chat_confirm_stop_broadcast_format",
                    bundle: Bundle.module,
                    comment: ""
                ),
                name
            )
        }
    }

    // MARK: - Connectivity

    /// Copy for features that need the internet — the cloud AI
    /// backends — when the device is offline. Bonjour scanning and
    /// Apple Intelligence run without it and never show these.
    public enum Connectivity {

        public static var offlineTitle: LocalizedStringResource {
            .init("connectivity_offline_title", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Explains why a cloud AI surface is paused while offline.
        public static var offlineCloudAI: LocalizedStringResource {
            .init("connectivity_offline_cloud_ai", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Shown when a cloud AI request fails for lack of a connection.
        public static var requestFailed: LocalizedStringResource {
            .init("connectivity_request_failed", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// Under the selected cloud backend's controls in Settings.
        public static var settingsOfflineNote: LocalizedStringResource {
            .init("connectivity_settings_offline_note", bundle: .atURL(Bundle.module.bundleURL))
        }

        /// VoiceOver hint for the chat Send button while offline.
        public static var sendOfflineHint: LocalizedStringResource {
            .init("connectivity_send_offline_hint", bundle: .atURL(Bundle.module.bundleURL))
        }
    }

    // MARK: - Siri
    //
    // What Siri says after the Scan and List actions run. Returned as
    // resolved `String`s because the replies are assembled from several
    // pieces at runtime. Each lookup carries its English text as the
    // fallback so the reply still reads correctly where the catalog
    // doesn't resolve (`swift test` from the CLI).

    public enum Siri {

        /// "%lld devices", with plural variations.
        public static func deviceCount(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_device_count", bundle: Bundle.module, value: "%lld devices", comment: ""),
                count
            )
        }

        /// "%lld Bonjour services", with plural variations.
        public static func serviceCount(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_service_count", bundle: Bundle.module, value: "%lld Bonjour services", comment: ""),
                count
            )
        }

        /// "Found 3 devices advertising 7 Bonjour services: 2 Apple devices and 1 printer."
        public static func foundSummary(devices: String, services: String, breakdown: String) -> String {
            String(
                format: NSLocalizedString(
                    "siri_found_summary",
                    bundle: Bundle.module,
                    value: "Found %1$@ advertising %2$@: %3$@.",
                    comment: ""
                ),
                devices,
                services,
                breakdown
            )
        }

        /// "It's Living Room." Names the only device found.
        public static func singleDevice(_ name: String) -> String {
            String(
                format: NSLocalizedString("siri_single_device", bundle: Bundle.module, value: "It's %@.", comment: ""),
                name
            )
        }

        /// "They include Living Room, Office Printer, and 2 more."
        public static func theyInclude(_ names: String) -> String {
            String(
                format: NSLocalizedString("siri_they_include", bundle: Bundle.module, value: "They include %@.", comment: ""),
                names
            )
        }

        /// "%lld more", with plural variations. The tail of a list of names.
        public static func moreCount(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_more_count", bundle: Bundle.module, value: "%lld more", comment: ""),
                count
            )
        }

        public static var noServicesFound: String {
            NSLocalizedString(
                "siri_no_services_found",
                bundle: Bundle.module,
                value: "I didn't find any Bonjour services on your network. "
                    + "If you haven't allowed KozBon to access your local network, open the app once to allow it.",
                comment: ""
            )
        }

        public static var notOnLocalNetwork: String {
            NSLocalizedString(
                "siri_not_on_local_network",
                bundle: Bundle.module,
                value: "You're not connected to Wi-Fi or Ethernet, so there's no local network to scan.",
                comment: ""
            )
        }

        // MARK: Device Categories

        public static func appleDevices(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_category_apple_devices", bundle: Bundle.module, value: "%lld Apple devices", comment: ""),
                count
            )
        }

        public static func mediaDevices(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_category_media_devices", bundle: Bundle.module, value: "%lld media devices", comment: ""),
                count
            )
        }

        public static func printers(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_category_printers", bundle: Bundle.module, value: "%lld printers or scanners", comment: ""),
                count
            )
        }

        public static func smartHomeDevices(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_category_smart_home", bundle: Bundle.module, value: "%lld smart home devices", comment: ""),
                count
            )
        }

        public static func computers(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_category_computers", bundle: Bundle.module, value: "%lld computers or servers", comment: ""),
                count
            )
        }

        public static func otherDevices(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_category_other_devices", bundle: Bundle.module, value: "%lld other devices", comment: ""),
                count
            )
        }

        // MARK: Find, Is Online, Explain, Broadcast

        public static var noMatchingServices: String {
            NSLocalizedString(
                "siri_no_matching_services",
                bundle: Bundle.module,
                value: "I didn't find any matching services on your network.",
                comment: ""
            )
        }

        /// "Yes, Living Room TV is on your network."
        public static func deviceOnline(_ name: String) -> String {
            String(
                format: NSLocalizedString(
                    "siri_device_online",
                    bundle: Bundle.module,
                    value: "Yes, %@ is on your network.",
                    comment: ""
                ),
                name
            )
        }

        /// "I couldn't find Living Room TV on your network."
        public static func deviceNotFound(_ name: String) -> String {
            String(
                format: NSLocalizedString(
                    "siri_device_not_found",
                    bundle: Bundle.module,
                    value: "I couldn't find %@ on your network.",
                    comment: ""
                ),
                name
            )
        }

        public static var explanationUnavailable: String {
            NSLocalizedString(
                "siri_explanation_unavailable",
                bundle: Bundle.module,
                value: "Insights aren't available right now. Check the AI settings in KozBon.",
                comment: ""
            )
        }

        /// Spoken when Insights needs a cloud model and the device is offline.
        public static var explanationOffline: String {
            NSLocalizedString(
                "siri_explanation_offline",
                bundle: Bundle.module,
                value: "Insights need an internet connection with the AI model selected in KozBon. Try again when you're back online.",
                comment: ""
            )
        }

        /// "Broadcasting AirPlay on port 7000." The port is passed as
        /// text so it isn't read with a thousands separator.
        public static func broadcastStarted(_ name: String, port: String) -> String {
            String(
                format: NSLocalizedString(
                    "siri_broadcast_started",
                    bundle: Bundle.module,
                    value: "Broadcasting %1$@ on port %2$@.",
                    comment: ""
                ),
                name,
                port
            )
        }

        public static var broadcastTCPOnly: String {
            NSLocalizedString(
                "siri_broadcast_tcp_only",
                bundle: Bundle.module,
                value: "KozBon can only broadcast TCP services.",
                comment: ""
            )
        }

        public static var openAppAndRetry: String {
            NSLocalizedString(
                "siri_open_app_and_retry",
                bundle: Bundle.module,
                value: "Open KozBon and try again.",
                comment: ""
            )
        }

        /// "Stopped 2 broadcasts.", with plural variations.
        public static func stoppedBroadcasts(_ count: Int) -> String {
            String.localizedStringWithFormat(
                NSLocalizedString("siri_stopped_broadcasts", bundle: Bundle.module, value: "Stopped %lld broadcasts.", comment: ""),
                count
            )
        }

        public static var noBroadcasts: String {
            NSLocalizedString(
                "siri_no_broadcasts",
                bundle: Bundle.module,
                value: "Nothing is broadcasting right now.",
                comment: ""
            )
        }
    }

    // MARK: - Help Menu (macOS)
    //
    // Items shown in the macOS Help menu via `CommandGroup(replacing: .help)`.
    // Each item is a `Link` to an authoritative external resource so the user
    // can dig deeper without leaving the app's worldview. Localized so the
    // menu reads natively for non-English macOS users.

    public enum Help {

        public static var kozbonOnGitHub: LocalizedStringResource {
            .init("help_kozbon_on_github", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var ianaServiceRegistry: LocalizedStringResource {
            .init("help_iana_service_registry", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var aboutBonjour: LocalizedStringResource {
            .init("help_about_bonjour", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var applePortsReference: LocalizedStringResource {
            .init("help_apple_ports_reference", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var mdnsSpecification: LocalizedStringResource {
            .init("help_mdns_specification", bundle: .atURL(Bundle.module.bundleURL))
        }

        public static var dnssdSpecification: LocalizedStringResource {
            .init("help_dnssd_specification", bundle: .atURL(Bundle.module.bundleURL))
        }
    }
}

// swiftlint:enable file_length
