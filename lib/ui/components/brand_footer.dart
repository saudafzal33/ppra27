import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Persistent branding shown on every screen.
///
/// Required by the human who pays the bills: "Crafted for Compliance by Struc-Arch"
/// with Struc-Arch in dark red and tappable.
class BrandFooter extends StatelessWidget {
  const BrandFooter({super.key});

  static const _url = 'https://strucarchpakistan.com';

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bottom = MediaQuery.of(context).viewPadding.bottom;

    // Let taps/scroll pass through everywhere except the clickable brand.
    return IgnorePointer(
      ignoring: true,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(12, 6, 12, 6 + bottom * 0.0),
            child: Material(
              color: Colors.transparent,
              child: IgnorePointer(
                ignoring: false,
                child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: cs.surface.withOpacity(0.72),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                ),
                child: RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                    children: [
                      const TextSpan(text: 'Crafted for Compliance by '),
                      TextSpan(
                        text: 'Struc-Arch',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF7A0B0B), // dark red
                              fontWeight: FontWeight.w900,
                              decoration: TextDecoration.underline,
                            ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            final uri = Uri.parse(_url);
                            if (await canLaunchUrl(uri)) {
                              await launchUrl(uri, mode: LaunchMode.externalApplication);
                            }
                          },
                      ),
                    ],
                  ),
                ),
              ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
