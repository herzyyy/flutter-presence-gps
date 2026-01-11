import 'package:flutter/material.dart';
import '../models/user.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/modern_card.dart';

class CompanyInfoPage extends StatelessWidget {
  final Student student;

  const CompanyInfoPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Perusahaan',
        showBack: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoBanner(theme),
            const SizedBox(height: 24),

            Text(
              'Profil Perusahaan',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            /// COMPANY HEADER
            ModernCard(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.apartment_rounded,
                        color: theme.colorScheme.primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PT. Glosindo',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Perusahaan Teknologi & Layanan',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            _buildSection(
              theme,
              title: 'Tentang Kami',
              content:
                  'PT. Glosindo merupakan perusahaan yang bergerak di bidang teknologi dan layanan profesional. Kami berkomitmen memberikan solusi inovatif dan berkualitas untuk mendukung transformasi digital di berbagai industri.',
            ),

            const SizedBox(height: 16),

            _buildSection(
              theme,
              title: 'Visi',
              content:
                  'Menjadi perusahaan teknologi terkemuka yang inovatif dan memberikan nilai tambah berkelanjutan bagi seluruh stakeholder.',
            ),

            const SizedBox(height: 16),

            _buildSection(
              theme,
              title: 'Misi',
              content:
                  '• Menyediakan solusi teknologi berkualitas tinggi\n'
                  '• Mengembangkan SDM yang profesional dan kompeten\n'
                  '• Membangun kemitraan jangka panjang\n'
                  '• Berinovasi untuk meningkatkan efisiensi dan produktivitas',
            ),

            const SizedBox(height: 16),

            _buildSection(
              theme,
              title: 'Nilai Perusahaan',
              content:
                  '• Integritas dan transparansi\n'
                  '• Inovasi berkelanjutan\n'
                  '• Kolaborasi dan sinergi\n'
                  '• Komitmen terhadap kualitas terbaik',
            ),

            const SizedBox(height: 24),

            Text(
              'Informasi Kontak',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),

            ModernCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildContactItem(
                      theme,
                      Icons.location_on_outlined,
                      'Alamat',
                      'Jl. Merdeka No. 123, Jakarta, Indonesia',
                    ),
                    _buildContactItem(
                      theme,
                      Icons.phone_outlined,
                      'Telepon',
                      '+62 21 5555 1234',
                    ),
                    _buildContactItem(
                      theme,
                      Icons.email_outlined,
                      'Email',
                      'info@glosindo.com',
                    ),
                    _buildContactItem(
                      theme,
                      Icons.language_outlined,
                      'Website',
                      'www.glosindo.com',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Media Sosial',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                _buildSocialButton(
                  theme,
                  Icons.facebook,
                  Colors.blue,
                ),
                const SizedBox(width: 12),
                _buildSocialButton(
                  theme,
                  Icons.camera_alt_outlined,
                  Colors.pink,
                ),
                const SizedBox(width: 12),
                _buildSocialButton(
                  theme,
                  Icons.trending_up,
                  Colors.blueAccent,
                ),
                const SizedBox(width: 12),
                _buildSocialButton(
                  theme,
                  Icons.link,
                  Colors.grey,
                ),
              ],
            ),

            const SizedBox(height: 32),

            Center(
              child: Text(
                '© 2024 PT. Glosindo. All rights reserved.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[500],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= INFO BANNER =================
  Widget _buildInfoBanner(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            size: 18,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Informasi perusahaan bersifat demo untuk keperluan UI/UX.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================= SECTION CARD =================
  Widget _buildSection(
    ThemeData theme, {
    required String title,
    required String content,
  }) {
    return ModernCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[800],
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= CONTACT ITEM =================
  Widget _buildContactItem(
    ThemeData theme,
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: theme.colorScheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ================= SOCIAL BUTTON =================
  Widget _buildSocialButton(
    ThemeData theme,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color),
    );
  }
}
