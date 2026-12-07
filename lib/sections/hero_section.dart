import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../utils/url_launcher_helper.dart';
import '../widgets/hero_buttons.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback? onViewWorkTap;

  const HeroSection({super.key, this.onViewWorkTap});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Animation<double> _fadeAt(double start, double end) => CurvedAnimation(
        parent: _ctrl,
        curve: Interval(start, end, curve: Curves.easeOut),
      );

  Animation<Offset> _slideAt(double start, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _ctrl,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final size = MediaQuery.sizeOf(context);

    return Container(
      constraints: BoxConstraints(minHeight: size.height * 0.92),
      color: AppColors.background,
      child: Stack(
        children: [
          // Violet blob — top left
          Positioned(
            top: -80,
            left: -80,
            child: Container(
              width: 520,
              height: 520,
              decoration: BoxDecoration(
                gradient: RadialGradient(colors: [
                  AppColors.accent.withValues(alpha: 0.13),
                  Colors.transparent,
                ]),
              ),
            ),
          ),
          // Cyan blob — top right
          Positioned(
            top: -40,
            right: -100,
            child: Container(
              width: 380,
              height: 380,
              decoration: BoxDecoration(
                gradient: RadialGradient(colors: [
                  AppColors.cyan.withValues(alpha: 0.08),
                  Colors.transparent,
                ]),
              ),
            ),
          ),
          // Orange blob — bottom right
          Positioned(
            bottom: 0,
            right: 80,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                gradient: RadialGradient(colors: [
                  AppColors.orange.withValues(alpha: 0.06),
                  Colors.transparent,
                ]),
              ),
            ),
          ),
          // Content
          Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 60,
              vertical: 80,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Available badge
                // FadeTransition(
                //   opacity: _fadeAt(0.0, 0.4),
                //   child: SlideTransition(
                //     position: _slideAt(0.0, 0.45),
                //     child: const AvailableBadge(),
                //   ),
                // ),
                // const SizedBox(height: 28),

                // Greeting
                FadeTransition(
                  opacity: _fadeAt(0.0, 0.4),
                  child: SlideTransition(
                    position: _slideAt(0.0, 0.4),
                    child: Text(
                      'Hello I\'m',
                      style: TextStyle(fontFamily: 'Poppins',
                        color: AppColors.accent,
                        fontSize: isMobile ? 20 : 28,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Name
                FadeTransition(
                  opacity: _fadeAt(0.0, 0.5),
                  child: SlideTransition(
                    position: _slideAt(0.0, 0.5),
                    child: Text(
                      'Mariam Elmogy',
                      style:
                          (isMobile
                              ? Theme.of(context).textTheme.displayMedium
                              : Theme.of(context).textTheme.displayLarge)
                              ?.copyWith(
                        fontSize: isMobile ? 40 : 68,
                      ),
                    ),
                  ),
                ),

                // Title
                FadeTransition(
                  opacity: _fadeAt(0.1, 0.6),
                  child: SlideTransition(
                    position: _slideAt(0.1, 0.6),
                    child: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [AppColors.accent, AppColors.accentLight],
                      ).createShader(bounds),
                      child: Text(
                        'Flutter Developer',
                        style: TextStyle(fontFamily: 'Poppins',
                          color: Colors.white,
                          fontSize: isMobile ? 24 : 36,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Bio
                FadeTransition(
                  opacity: _fadeAt(0.2, 0.7),
                  child: SlideTransition(
                    position: _slideAt(0.2, 0.7),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: Text(
                        'Flutter developer with 3+ years building and shipping '
                        'cross-platform mobile apps. Currently the sole Flutter '
                        'developer at Leggera Techs, owning six Flutter projects '
                        'end-to-end — architecture, development, testing, and '
                        'App Store / Google Play release. Two of my apps are live '
                        'on the App Store. I build in Arabic and English with full '
                        'RTL support.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: isMobile ? 15 : 17,
                            ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Location chip
                FadeTransition(
                  opacity: _fadeAt(0.2, 0.7),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: AppColors.accent.withValues(alpha: 0.8),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Alexandria, Egypt',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary.withValues(alpha: 0.9),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // CTA Buttons
                FadeTransition(
                  opacity: _fadeAt(0.3, 0.8),
                  child: SlideTransition(
                    position: _slideAt(0.3, 0.8),
                    child: isMobile
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              HeroPrimaryButton(
                                label: 'View My Work',
                                icon: Icons.arrow_downward_rounded,
                                onTap: widget.onViewWorkTap ?? () {},
                              ),
                              const SizedBox(height: 12),
                              HeroSecondaryButton(
                                label: 'Get In Touch',
                                onTap: () =>
                                    launchEmail(PortfolioData.email),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  HeroIconLinkButton(
                                    icon: FontAwesomeIcons.github,
                                    url: PortfolioData.githubUrl,
                                    tooltip: 'GitHub',
                                  ),
                                  const SizedBox(width: 12),
                                  HeroIconLinkButton(
                                    icon: FontAwesomeIcons.linkedin,
                                    url: PortfolioData.linkedinUrl,
                                    tooltip: 'LinkedIn',
                                  ),
                                  if (PortfolioData.resumeUrl.isNotEmpty) ...[
                                    const SizedBox(width: 12),
                                    HeroIconLinkButton(
                                      icon: Icons.description_outlined,
                                      url: PortfolioData.resumeUrl,
                                      tooltip: 'Resume',
                                      isMaterial: true,
                                      isDownload: false,
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          )
                        : Wrap(
                            spacing: 14,
                            runSpacing: 14,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              HeroPrimaryButton(
                                label: 'View My Work',
                                icon: Icons.arrow_downward_rounded,
                                onTap: widget.onViewWorkTap ?? () {},
                              ),
                              HeroSecondaryButton(
                                label: 'Get In Touch',
                                onTap: () =>
                                    launchEmail(PortfolioData.email),
                              ),
                              HeroIconLinkButton(
                                icon: FontAwesomeIcons.github,
                                url: PortfolioData.githubUrl,
                                tooltip: 'GitHub',
                              ),
                              HeroIconLinkButton(
                                icon: FontAwesomeIcons.linkedin,
                                url: PortfolioData.linkedinUrl,
                                tooltip: 'LinkedIn',
                              ),
                              HeroIconLinkButton(
                                icon: Icons.description_outlined,
                                url: PortfolioData.resumeUrl,
                                tooltip: 'Open Resume',
                                isMaterial: true,
                                isDownload: true,
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
          ),
        ],
      ),
    );
  }
}
