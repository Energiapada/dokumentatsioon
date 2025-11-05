# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.9.0] - 2025-11-05

### Added
- **Off-Grid Protection**: Automatic detection of grid loss with instant switch to battery power for VooluVõlur and Fusebox integrations
- **AC Coupled Inverters**: Support for separate PV inverter devices in AC coupled multi-inverter setups
- **Grid Loss Alerts**: Real-time alerts for inverter communication issues and grid loss detection in VRM integration
- **UI Controls**: Hide/show selector for multi-inverter systems connected to generator port
- **Enhanced Monitoring**: Inverter communication timeout increased to 15 seconds to prevent false triggers in large parallel systems

### Changed
- **VooluVõlur**: Now works without requiring solar forecast data, making it more reliable in various conditions
- **Auto Updates**: Automatic updates enabled by default, running at midnight
- **Fusebox Integration**: Improved work mode synchronization to ensure global variable values are always used
- **VRM Integration**: Enhanced Ve.Bus state reporting with better reliability

### Fixed
- **Timezone Bug**: Fixed UTC timezone handling issue
- **Grid Export Limiter**: Fixed issue where export limiter was incorrectly always active
- **Auto Update**: Fixed automatic update system not triggering correctly
- **Solar Data**: Improved handling of missing solar forecast data in Magic mode

## [1.8.6] - Previous Release

### Added
- **NPS Integration**: Added 5-second delay for Nord Pool Spot triggers to allow system gates to close properly
- **Update Notifications**: Enhanced update system with available version numbers and success/failure messages

### Changed
- **Fusebox Logic**: Improved "Pass work commands only" logic for better command handling
- **NPS/VV Graphs**: Fixed and improved graph display in user interface

### Fixed
- **Fusebox Idle Mode**: Fixed idle command not triggering correctly
- **NPS UI Status**: Fixed status indicator display issues
- **Node-RED Restart**: Improved process detection in restart script

## [1.8.0] - Previous Release

### Added
- **Automatic Updates**: System automatically checks and installs updates at midnight
- **Manual Upgrade**: Added upgrade button in UI for user-initiated updates
- **Node-RED Restart Script**: Script for safely restarting Node-RED service

### Fixed
- **Fusebox Idle Mode**: Fixed issue where idle mode wasn't triggering for simple mode commands
- **Battery Readings**: Fixed reverse reading issue for high-voltage battery current measurements

## [1.7.5] - Previous Release

### Added
- **Multi-Inverter Support**: Automatic detection of solar chargers and MPPT controllers in multi-inverter setups
- **Enhanced Battery Data**: More detailed battery information for Deye HP inverters
- **EVSE Scheduling**: Enabled scheduling functionality for electric vehicle charging
- **Performance**: Reduced CPU load for Smart EVSE systems

### Fixed
- **Fusebox Commands**: Fixed bug preventing work commands from being forwarded correctly
- **Legacy Inverters**: Fixed compatibility issue with older LP3 inverters with incorrect MPPT register values
- **EV Charger Updates**: Fixed electric vehicle charger not being updated by Fusebox integration
- **EVSE Mode Loop**: Fixed infinite loop issue in EVSE mode

## [1.7.0] - Previous Release

### Changed
- **NPS Markets**: Switched Nord Pool Spot market integration to 15-minute intervals for better accuracy
- **Battery Management**: Added automatic battery reset to 50% when no data is available
- **Fusebox Reporting**: Implemented 1-second rate limiting for state reports to reduce load
- **System Initialization**: Added battery minimum and maximum limits to system startup

### Fixed
- **Schedule Integration**: Fixed schedule always being sent as Fusebox end command
- **NPS Rules**: Fixed bug preventing rules from working correctly during hours 00-09
- **UI Schedule**: Fixed schedule visibility reset issue on system boot

## [1.6.0] - Previous Release

### Added
- **EVSE Control**: EVSE v3 can now be controlled via Logic system
- **Schedule Fallback**: Made schedule permanent and available as Fusebox fallback option
- **ENTSOE Integration**: Added ENTSOE as an alternative energy price data source

### Changed
- **Deye Integration**: Updated dbus-deye module to version 1.1.1 with improved functionality

### Fixed
- **EV Charger Status**: Fixed status reporting for BENY EV chargers

## [1.5.5] - Previous Release

### Added
- **Relay Control**: Improved relay control system that ignores state when no rules are set, with manual control switches in UI
- **Fusebox Controls**: Added share percentage control for Fusebox integration
- **Modbus Status**: Added visual Modbus status icon to toolbar
- **System Monitoring**: Added last packet time to communication status display
- **Reboot Control**: Added reboot toggle in UI and watchdog logic

### Changed
- **UI Defaults**: Changed default battery charge/discharge amp values to 0 in user interface
- **Fusebox Reporting**: Improved state and capacity reporting to respect global status and grid import switch position
- **Installer Settings**: Moved installer settings to hidden menu for better organization

### Fixed
- **Multi-Inverter Availability**: Fixed incorrect availability reporting for multi-inverter setups to Fusebox
- **Communication Icon**: Fixed placement of communication status icon on screen

## [1.5.4] - Previous Release

### Added
- **Grid Import Limit**: Added grid import limit functionality to Fusebox integration
- **NPS Stop Loss**: Added option to toggle Nord Pool Spot stop loss sell functionality
- **Read-Only Mode**: Added read-only mode option for system protection
- **NPS Autotune**: Added automatic tuning functionality for Nord Pool Spot price optimization (v0.0.1)
- **Tronity Integration**: Added ability to disable Tronity integration when not needed

### Changed
- **Export Limiting**: Enabled parallel production and export limiting functionality
- **Deye Templates**: Updated Deye inverter configuration templates
- **MQTT Devices**: Updated dbus-mqtt-devices to version 0.8.0

### Fixed
- **Grid Export Limit Storage**: Fixed variable storage for grid export limits
- **Fusebox Queries**: Disabled queries when Fusebox is disabled or not configured correctly
- **Fusebox ACK Reporting**: Fixed acknowledgment reporting issues
- **Integrations UI**: Fixed dropdown menus in integrations user interface

## [1.5.1] - Previous Release

### Added
- **NPS Price Limiting**: Added price limit functionality that triggers when no mode change is planned
- **Battery Power Limiting**: Added battery maximum power as a limiter in Magic mode
- **AC Power Measurements**: Added AC power measurement capabilities
- **GEN Port Detection**: Automatic detection of generator port and AC-coupled PV information

### Changed
- **Magic Mode**: Redesigned with improved logic and safety margins (increased to 30%)
- **NPS Logic**: Added minimum NPS price check to proactive sell actions
- **Battery Safety**: Increased high safety margin to 30% for better protection

### Fixed
- **Battery SoC Updates**: Fixed battery state of charge update issues in Magic mode
- **NPS Export Limit**: Fixed export limit checking to run globally once per minute
- **Victron Power Reading**: Fixed power reading calculations for Victron systems
- **Energy Flow**: Fixed VRM energy flow calculations and battery energy calculations

## [1.5.0] - Previous Release

### Added
- **NPS Graph**: Added Nord Pool Spot price graph with toggle functionality
- **Timezone Support**: Added timezone checking for VooluVõlur system
- **Fusebox Filtering**: Added garbage data filtering for Fusebox integration
- **Smart EVSE Display**: Added power display for Smart EVSE when no meter is present
- **Custom Services**: Added custom services.yml configuration

### Changed
- **VooluVõlur Update Interval**: Changed update interval to 10 minutes
- **Modbus Polling**: Reduced polling rate on less important items to improve performance
- **MQTT Rate Limiting**: Added additional rate limiting for MQTT communications
- **UI Refreshes**: Disabled unnecessary UI refreshes to reduce system load

### Fixed
- **NPS Work Hours**: Fixed work hours processing capped to 24 hours
- **MQTT Device Registration**: Fixed device registration issues
- **VRM Energy Calculations**: Fixed PV energy calculation by removing incorrect battery-to-inverter energy
- **Fusebox Charge Disable**: Fixed charge disable functionality
- **Victron Power Graph**: Fixed power graph display issues

## [1.4.9] - Previous Release

### Added
- **Version Checking**: Added version checking system with user-initiated upgrade support
- **Bearer Authentication**: Added bearer authentication for system updates
- **NPS Advanced Rules**: Added advanced ruleset for Nord Pool Spot optimization
- **VAT and Fees**: Added toggles for VAT and fees in NPS price configuration
- **Private NTP**: Added private NTP server support
- **Status Reporting**: Added status reporting functionality to Fusebox integration

### Changed
- **NPS API**: Switched primary API to Nord Pool Spot with Elering as backup
- **Fusebox Reporting Interval**: Changed reporting interval to 10 seconds
- **Node-RED Settings**: Updated to reflect current version information

### Fixed
- **Fusebox Battery Limits**: Fixed battery limit calculation bugs
- **NPS Graph**: Fixed graph display issues
- **UI Work Mode Refresh**: Fixed work mode refresh functionality
- **Night Tariff**: Fixed night tariff calculation issues
- **Fusebox API**: Fixed API zero value handling when no data is available
- **Fusebox BRP Display**: Fixed display issues in Fusebox integration
