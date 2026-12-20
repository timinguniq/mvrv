import 'package:flutter/material.dart';
import 'package:mvrv/theme/theme.dart';
import 'package:url_launcher/url_launcher.dart';

/// 온체인 데이터(MVRV Z-Score / NUPL) 출처 표기
///
/// Bitview 데이터 라이선스(CC BY 4.0) 조건에 따라 출처 · 라이선스명 · 링크를 표시한다.
class DataSourceCredit extends StatelessWidget {
  const DataSourceCredit({super.key});

  static final _sourceUrl = Uri.parse('https://bitview.space');
  static final _licenseUrl = Uri.parse(
    'https://creativecommons.org/licenses/by/4.0/',
  );

  static const _textStyle = TextStyle(
    color: DashboardPalette.textMuted,
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text('On-chain data: ', style: _textStyle),
          _CreditLink(label: 'Bitview (bitview.space)', url: _sourceUrl),
          const Text(' · ', style: _textStyle),
          _CreditLink(label: 'CC BY 4.0', url: _licenseUrl),
        ],
      ),
    );
  }
}

class _CreditLink extends StatelessWidget {
  const _CreditLink({required this.label, required this.url});

  final String label;
  final Uri url;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(url, mode: LaunchMode.externalApplication),
      behavior: HitTestBehavior.opaque,
      child: Text(
        label,
        style: DataSourceCredit._textStyle.copyWith(
          decoration: TextDecoration.underline,
          decorationColor: DashboardPalette.textMuted,
        ),
      ),
    );
  }
}
