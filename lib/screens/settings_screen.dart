import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final StorageService _storageService = StorageService();
  
  Map<String, dynamic> _settings = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await _storageService.getUserSettings();
    setState(() {
      _settings = settings;
      _isLoading = false;
    });
  }

  Future<void> _updateSetting(String key, dynamic value) async {
    setState(() {
      _settings[key] = value;
    });
    await _storageService.saveUserSettings(_settings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Paramètres',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).primaryColor,
                const Color(0xFF8B5CF6),
              ],
            ),
          ),
        ),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildSectionHeader('Préférences générales'),
                _buildSwitchTile(
                  'Mode sombre',
                  'Activer le thème sombre',
                  Icons.dark_mode,
                  _settings['darkMode'] ?? false,
                  (value) => _updateSetting('darkMode', value),
                ),
                _buildSwitchTile(
                  'Notifications',
                  'Recevoir des notifications',
                  Icons.notifications,
                  _settings['notificationsEnabled'] ?? true,
                  (value) => _updateSetting('notificationsEnabled', value),
                ),
                
                const SizedBox(height: 24),
                _buildSectionHeader('Audio et vibration'),
                _buildSwitchTile(
                  'Son',
                  'Activer les effets sonores',
                  Icons.volume_up,
                  _settings['soundEnabled'] ?? true,
                  (value) => _updateSetting('soundEnabled', value),
                ),
                _buildSwitchTile(
                  'Vibration',
                  'Activer la vibration',
                  Icons.vibration,
                  _settings['vibrationEnabled'] ?? true,
                  (value) => _updateSetting('vibrationEnabled', value),
                ),
                
                const SizedBox(height: 24),
                _buildSectionHeader('Langue'),
                _buildLanguageSelector(),
                
                const SizedBox(height: 24),
                _buildSectionHeader('Données'),
                _buildDataManagementSection(),
                
                const SizedBox(height: 24),
                _buildSectionHeader('À propos'),
                _buildAboutSection(),
              ],
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        secondary: Icon(icon, color: Theme.of(context).primaryColor),
        value: value,
        onChanged: onChanged,
        activeColor: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildLanguageSelector() {
    final languages = [
      {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
      {'code': 'en', 'name': 'English', 'flag': '🇺🇸'},
      {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
      {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
    ];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.language,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Langue de l\'application',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: languages.map((language) {
                final isSelected = _settings['language'] == language['code'];
                return InkWell(
                  onTap: () => _updateSetting('language', language['code']),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).primaryColor
                          : Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : Colors.grey[300]!,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          language['flag']!,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          language['name']!,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataManagementSection() {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              Icons.backup,
              color: Theme.of(context).primaryColor,
            ),
            title: const Text('Sauvegarder les données'),
            subtitle: const Text('Exporter vos progrès'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showBackupDialog(),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.restore,
              color: Theme.of(context).primaryColor,
            ),
            title: const Text('Restaurer les données'),
            subtitle: const Text('Importer vos progrès'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showRestoreDialog(),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.delete_forever,
              color: Colors.red,
            ),
            title: const Text('Effacer toutes les données'),
            subtitle: const Text('Attention : action irréversible'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showClearDataDialog(),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              Icons.info,
              color: Theme.of(context).primaryColor,
            ),
            title: const Text('Version de l\'application'),
            subtitle: const Text('1.0.0'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showVersionInfo(),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.description,
              color: Theme.of(context).primaryColor,
            ),
            title: const Text('Conditions d\'utilisation'),
            subtitle: const Text('Lire les conditions'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showTermsOfService(),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.privacy_tip,
              color: Theme.of(context).primaryColor,
            ),
            title: const Text('Politique de confidentialité'),
            subtitle: const Text('Lire la politique'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showPrivacyPolicy(),
          ),
        ],
      ),
    );
  }

  void _showBackupDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sauvegarde'),
        content: const Text(
          'Cette fonctionnalité sera disponible dans une prochaine version.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showRestoreDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restauration'),
        content: const Text(
          'Cette fonctionnalité sera disponible dans une prochaine version.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Effacer les données'),
        content: const Text(
          'Êtes-vous sûr de vouloir effacer toutes vos données ? Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              await _storageService.clearAllData();
              Navigator.of(context).pop();
              _loadSettings();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Toutes les données ont été effacées'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Effacer'),
          ),
        ],
      ),
    );
  }

  void _showVersionInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informations de version'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quiz App v1.0.0'),
            SizedBox(height: 8),
            Text('Développé avec Flutter'),
            SizedBox(height: 8),
            Text('© 2025 Quiz App Team'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showTermsOfService() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Conditions d\'utilisation'),
        content: const SingleChildScrollView(
          child: Text(
            'Conditions d\'utilisation de Quiz App...\n\n'
            '1. Utilisation de l\'application\n'
            '2. Contenu et propriété intellectuelle\n'
            '3. Limitation de responsabilité\n'
            '4. Modifications des conditions\n\n'
            'En utilisant cette application, vous acceptez ces conditions.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('J\'accepte'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicy() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Politique de confidentialité'),
        content: const SingleChildScrollView(
          child: Text(
            'Politique de confidentialité de Quiz App...\n\n'
            '1. Collecte des données\n'
            '2. Utilisation des données\n'
            '3. Protection des données\n'
            '4. Vos droits\n\n'
            'Nous respectons votre vie privée et protégeons vos données.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }
}
