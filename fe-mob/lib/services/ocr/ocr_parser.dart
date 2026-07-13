import '../../models/routing_operation.dart';
import '../../models/material.dart';

class OcrParser {
  OcrParser._();

  /// Normalize OCR text: collapse tabs/newlines into spaces, trim repeated spaces.
  static String _normalize(String text) {
    return text
        .replaceAll(RegExp(r'[\t]+'), ' ')
        .replaceAll(RegExp(r'[\r\n]+'), ' ')
        .replaceAll(RegExp(r' {2,}'), ' ')
        .trim();
  }

  // --- Production Order ---
  static final _productionOrderPatterns = [
    RegExp(
      r'(?:Pr\.?\s*order\s*No\.?|Production\s*Order|PROD\s*ORDER|'
      r'Order\s*No\.?|Order\s*Number|SAP\s*Order|Prod\.?\s*Ord\.?)'
      r'[\s:\-#]*([A-Z0-9\-/]{4,20})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:رقم\s*أمر\s*الإنتاج|أمر\s*عمل)'
      r'[\s:\-#]*([A-Z0-9\-/]{4,20})',
      caseSensitive: false,
    ),
  ];

  // --- Material Number ---
  static final _materialNumberPatterns = [
    RegExp(
      r'Material[\s:\-#]*([A-Z0-9\-]{6,25})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Material\s*(?:No\.?|Number|Code|ID)|'
      r'MAT(?:erial)?\.?\s*(?:No\.?|Num|Code)|'
      r'Part\s*(?:No\.?|Number)|'
      r'رقم\s*(?:المادة|القطعة)|المادة)'
      r'[\s:\-#]*([A-Z0-9\-]{4,25})',
      caseSensitive: false,
    ),
  ];

  // --- Description ---
  static final _descriptionPatterns = [
    RegExp(
      r'Description[\s:\-#]*(.{3,80})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Desc\.?|Part\s*Name|Material\s*Name|Product\s*Name|'
      r'الوصف|اسم\s*(?:القطعة|المادة))'
      r'[\s:\-#]*(.{3,80})',
      caseSensitive: false,
    ),
  ];

  // --- Quantity ---
  static final _quantityPatterns = [
    RegExp(
      r'(?:J\s*)?Qty\.?[\s:\-#]*([0-9][0-9,.]*)',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Quantity|QTY|Amount|Order\s*Qty|'
      r'الكمية|العدد|الكميه)'
      r'[\s:\-#]*([0-9][0-9,.]*)',
      caseSensitive: false,
    ),
  ];

  // --- Sequence Number ---
  static final _sequencePatterns = [
    RegExp(
      r'(?:Sequence\s*NO\.?|Sequence\s*No\.?)'
      r'[\s:\-#]*([A-Z0-9\-]+)',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:equence\s*No\.?|equence\s*NO\.?)'
      r'[\s:\-#]*([A-Z0-9\-]+)',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Sequence\s*Number|Sequence\s*Seq|'
      r'SEQ\.?\s*NO\.?|SEQ\.?\s*No\.?|Sequence)'
      r'[\s:\-#]*([A-Z0-9\-]+)',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:الترتيب|التسلسل)[\s:\-#]*([A-Z0-9\-]+)',
      caseSensitive: false,
    ),
  ];

  // --- Start Date ---
  static final _startDatePatterns = [
    RegExp(
      r'(?:Start\s*Date|Start\s*Da\s*te)'
      r'[\s:\-#]*(\d{1,2}[\s\/\-.]\d{1,2}[\s\/\-.]\d{2,4})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Plan(?:ned)?\s*Start|Begin\s*Date|From|'
      r'BASIC\s*START|'
      r'تاريخ\s*البداية|من\s*تاريخ)'
      r'[\s:\-#]*(\d{1,2}[\s\/\-.]\d{1,2}[\s\/\-.]\d{2,4})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Start|Plan\s*Start|BASIC\s*START)'
      r'[\s:\-#]*(\d{4}[\s\/\-.]\d{1,2}[\s\/\-.]\d{1,2})',
      caseSensitive: false,
    ),
  ];

  // --- End Date ---
  static final _endDatePatterns = [
    RegExp(
      r'(?:End\s*Date|End\s*Da\s*ta|End\s*Da\s*te)'
      r'[\s:\-#]*(\d{1,2}[\s\/\-.]\d{1,2}[\s\/\-.]\d{2,4})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Plan(?:ned)?\s*End|Due\s*Date|Finish\s*Date|'
      r'BASIC\s*FINISH|'
      r'تاريخ\s*النهاية|إلى\s*تاريخ)'
      r'[\s:\-#]*(\d{1,2}[\s\/\-.]\d{1,2}[\s\/\-.]\d{2,4})',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:End|Plan\s*End|BASIC\s*FINISH)'
      r'[\s:\-#]*(\d{4}[\s\/\-.]\d{1,2}[\s\/\-.]\d{1,2})',
      caseSensitive: false,
    ),
  ];

  // --- Size ---
  static final _sizePatterns = [
    RegExp(
      r'(?:Size\s*1|Length|L\s*[×xX]|CLMS\s*Length|Lg\.?|الطول)'
      r'[\s:\-#]*([0-9.,]+)',
      caseSensitive: false,
    ),
    RegExp(
      r'(?:Size\s*2|Width|W|العرض)'
      r'[\s:\-#]*([0-9.,]+)',
      caseSensitive: false,
    ),
    RegExp(r'(\d+\.?\d*)\s*[×xX]\s*(\d+\.?\d*)'),
  ];

  // --- BOM ---
  static final _bomLinePattern = RegExp(
    r'([A-Z]{2,3}\d{5,8}[A-Z0-9]*)\s+(.+?)\s+([\d.,]+)\s*$',
    caseSensitive: false,
    multiLine: true,
  );

  // --- Routing ---
  static final _routingLinePattern = RegExp(
    r'([A-Z]{3,10}\d{2,6})\s+(.+?)\s+(\d+\.?\d*)\s+(\d+\.?\d*)\s+(\d+\.?\d*)',
    caseSensitive: false,
    multiLine: true,
  );

  static ParsedFields parse(String text) {
    final normalized = _normalize(text);

    return ParsedFields(
      productionOrder:
          _extractFirstMatch(normalized, _productionOrderPatterns),
      materialNumber:
          _extractFirstMatch(normalized, _materialNumberPatterns),
      materialDescription:
          _extractFirstMatch(normalized, _descriptionPatterns),
      quantity: _extractInt(normalized, _quantityPatterns),
      sequenceNumber:
          _extractFirstMatch(normalized, _sequencePatterns),
      startDate: _extractFirstMatch(normalized, _startDatePatterns),
      endDate: _extractFirstMatch(normalized, _endDatePatterns),
      size1: _extractDoubleFromPatterns(
        normalized,
        _sizePatterns,
        index: 0,
      ),
      size2: _extractDoubleFromPatterns(
        normalized,
        _sizePatterns,
        index: 1,
      ),
      bom: _extractBom(normalized),
      routing: _extractRouting(normalized),
      rawText: text,
    );
  }

  static String? _extractFirstMatch(
    String text,
    List<RegExp> patterns,
  ) {
    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null) {
        return match.groupCount >= 1
            ? match.group(1)?.trim()
            : match.group(0)?.trim();
      }
    }
    return null;
  }

  static int? _extractInt(String text, List<RegExp> patterns) {
    final str = _extractFirstMatch(text, patterns);
    if (str == null) return null;
    return int.tryParse(str.replaceAll(RegExp(r'[,.]'), ''));
  }

  static double? _extractDoubleFromPatterns(
    String text,
    List<RegExp> patterns, {
    int index = 0,
  }) {
    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null && match.groupCount > index) {
        return double.tryParse(
          match.group(index + 1)?.replaceAll(',', '') ?? '',
        );
      }
    }
    return null;
  }

  static List<MaterialBom> _extractBom(String text) {
    final bom = <MaterialBom>[];
    for (final match in _bomLinePattern.allMatches(text)) {
      bom.add(MaterialBom(
        materialCode: match.group(1),
        description: match.group(2)?.trim(),
        quantity: double.tryParse(
          match.group(3)?.replaceAll(',', '') ?? '',
        ),
      ));
    }
    return bom;
  }

  static List<RoutingOperation> _extractRouting(String text) {
    final routing = <RoutingOperation>[];
    for (final match in _routingLinePattern.allMatches(text)) {
      routing.add(RoutingOperation(
        workCenter: match.group(1),
        description: match.group(2)?.trim(),
        setupTime: double.tryParse(match.group(3) ?? ''),
        machineTime: double.tryParse(match.group(4) ?? ''),
        laborTime: double.tryParse(match.group(5) ?? ''),
      ));
    }
    return routing;
  }
}

class ParsedFields {
  final String? productionOrder;
  final String? materialNumber;
  final String? materialDescription;
  final int? quantity;
  final String? sequenceNumber;
  final String? startDate;
  final String? endDate;
  final double? size1;
  final double? size2;
  final List<MaterialBom> bom;
  final List<RoutingOperation> routing;
  final String rawText;

  ParsedFields({
    this.productionOrder,
    this.materialNumber,
    this.materialDescription,
    this.quantity,
    this.sequenceNumber,
    this.startDate,
    this.endDate,
    this.size1,
    this.size2,
    this.bom = const [],
    this.routing = const [],
    required this.rawText,
  });
}
