import 'package:flutter/material.dart';
import 'package:connect_flutter_plugin/connect_flutter_plugin.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:yaml/yaml.dart';
import 'dart:io' show Platform;

class AppFooter extends StatefulWidget {
  const AppFooter({super.key});

  @override
  State<AppFooter> createState() => _AppFooterState();
}

class _AppFooterState extends State<AppFooter> {
  bool _showPackages = false;
  bool _showSDKConfig = false; // Set to true to display SDK configuration
  String _appKey = 'Loading...';
  String _sessionId = 'Loading...';
  String _connectVersion = 'Loading...';
  String _pluginVersion = 'Loading...';
  List<String> _packages = ['Loading...'];

  @override
  void initState() {
    super.initState();
    if (_showSDKConfig) {
      _loadSDKInfo();
    }
    _loadPackages();
  }

  Future<void> _loadSDKInfo() async {
    try {
      final appKey = await PluginConnect.appKey;
      final sessionId = await PluginConnect.connectSessionId;
      final connectVersion = await PluginConnect.connectVersion;
      final pluginVersion = await PluginConnect.pluginVersion;

      setState(() {
        _appKey = appKey;
        _sessionId = sessionId;
        _connectVersion = connectVersion;
        _pluginVersion = pluginVersion;
      });
    } catch (e) {
      setState(() {
        _appKey = 'Error loading';
        _sessionId = 'Error loading';
        _connectVersion = 'Error loading';
        _pluginVersion = 'Error loading';
      });
    }
  }

  Future<void> _loadPackages() async {
    try {
      final yamlString = await rootBundle.loadString('pubspec.yaml');
      final yaml = loadYaml(yamlString);

      final List<String> packages = [];

      // Add dependencies
      if (yaml['dependencies'] != null) {
        final deps = yaml['dependencies'] as YamlMap;
        deps.forEach((key, value) {
          if (value is YamlMap && value['sdk'] != null) {
            packages.add('$key (sdk)');
          } else if (value is String) {
            packages.add('$key: $value');
          } else {
            packages.add(key.toString());
          }
        });
      }

      // Add dev dependencies
      if (yaml['dev_dependencies'] != null) {
        final devDeps = yaml['dev_dependencies'] as YamlMap;
        devDeps.forEach((key, value) {
          if (value is YamlMap && value['sdk'] != null) {
            packages.add('$key (sdk) [dev]');
          } else if (value is String) {
            packages.add('$key: $value [dev]');
          } else {
            packages.add('$key [dev]');
          }
        });
      }

      setState(() {
        _packages = packages;
      });
    } catch (e) {
      setState(() {
        _packages = ['Error loading packages'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 40),

        // App Info Section
        _buildSectionHeader('App Info', textTheme, colorScheme),
        const SizedBox(height: 12),
        _buildInfoRow('Flutter Version:', '3.32.2', textTheme, colorScheme),
        _buildInfoRow('Dart Version:', '3.8.1', textTheme, colorScheme),
        _buildInfoRow(
            'Platform:', Platform.operatingSystem, textTheme, colorScheme),
        _buildInfoRow('Platform Version:', Platform.operatingSystemVersion,
            textTheme, colorScheme),

        const SizedBox(height: 24),

        // SDK Configuration Section
        if (_showSDKConfig) ...[
          _buildSectionHeader('SDK Configuration', textTheme, colorScheme),
          const SizedBox(height: 12),
          _buildInfoRow('App Key:', _appKey, textTheme, colorScheme),
          _buildInfoRow('Session ID:', _sessionId, textTheme, colorScheme),
          _buildInfoRow(
              'Connect Version:', _connectVersion, textTheme, colorScheme),
          _buildInfoRow(
              'Plugin Version:', _pluginVersion, textTheme, colorScheme),
          const SizedBox(height: 24),
        ],

        // Installed Packages Section
        _buildCollapsibleSection(
          'Installed Packages',
          _showPackages,
          () => setState(() => _showPackages = !_showPackages),
          textTheme,
          colorScheme,
        ),

        if (_showPackages) ...[
          const SizedBox(height: 12),
          _buildPackagesList(textTheme, colorScheme),
        ],
      ],
    );
  }

  Widget _buildSectionHeader(
      String title, TextTheme textTheme, ColorScheme colorScheme) {
    return Text(
      title,
      style: textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: colorScheme.primary,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, TextTheme textTheme,
      ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: textTheme.bodyMedium?.copyWith(
                fontFamily:
                    Platform.isIOS || Platform.isMacOS ? 'Menlo' : 'monospace',
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollapsibleSection(
    String title,
    bool isExpanded,
    VoidCallback onTap,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            isExpanded ? Icons.expand_less : Icons.expand_more,
            color: colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackagesList(TextTheme textTheme, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _packages.map((package) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Text(
              package,
              style: textTheme.bodySmall?.copyWith(
                fontFamily:
                    Platform.isIOS || Platform.isMacOS ? 'Menlo' : 'monospace',
                color: colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
