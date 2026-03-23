class IngredientScaler {
  static const int defaultServings = 4;

  static String scale(String ingredient, int targetServings, {int currentServings = defaultServings}) {
    if (currentServings == targetServings) return ingredient;

    final multiplier = targetServings / currentServings;
    
    // Match number at the beginning (e.g., "1kg", "500 g", "1.5 thìa")
    final regex = RegExp(r'^([0-9]*\.?[0-9]+)\s*([a-zA-ZáàảãạăắằẳẵặâấầẩẫậéèẻẽẹêếềểễệíìỉĩịóòỏõọôốồổỗộơớờởỡợúùủũụưứừửữựýỳỷỹỵđĐ]+)?\s*(.*)$', caseSensitive: false);
    final match = regex.firstMatch(ingredient.trim());

    if (match != null) {
      final qtyStr = match.group(1)!;
      double qty = double.tryParse(qtyStr) ?? 0;
      
      if (qty > 0) {
        double newQty = qty * multiplier;
        String unit = match.group(2) ?? '';
        String rest = match.group(3) ?? '';

        return _formatScaledIngredient(newQty, unit, rest);
      }
    }
    
    // If it starts with a fraction like "1/2 củ"
    final fractionRegex = RegExp(r'^([0-9]+)/([0-9]+)\s*([a-zA-ZáàảãạăắằẳẵặâấầẩẫậéèẻẽẹêếềểễệíìỉĩịóòỏõọôốồổỗộơớờởỡợúùủũụưứừửữựýỳỷỹỵđĐ]+)?\s*(.*)$', caseSensitive: false);
    final fractionMatch = fractionRegex.firstMatch(ingredient.trim());
    
    if (fractionMatch != null) {
        double num = double.parse(fractionMatch.group(1)!);
        double den = double.parse(fractionMatch.group(2)!);
        double qty = num / den;
        
        if (qty > 0) {
           double newQty = qty * multiplier;
           String unit = fractionMatch.group(3) ?? '';
           String rest = fractionMatch.group(4) ?? '';
           
           return _formatScaledIngredient(newQty, unit, rest);
        }
    }

    // If it doesn't match a recognizable quantity at the start, return as is.
    return ingredient;
  }

  static String _formatScaledIngredient(double newQty, String unit, String rest) {
    // Smart unit conversion
    if (unit.toLowerCase() == 'kg' && newQty < 1.0) {
      newQty = newQty * 1000;
      unit = 'g';
    } else if (unit.toLowerCase() == 'g' && newQty >= 1000) {
      newQty = newQty / 1000;
      unit = 'kg';
    } else if (unit.toLowerCase() == 'l' && newQty < 1.0) {
      newQty = newQty * 1000;
      unit = 'ml';
    } else if (unit.toLowerCase() == 'ml' && newQty >= 1000) {
      newQty = newQty / 1000;
      unit = 'l';
    }

    // Format number to remove trailing zeros (e.g., 2.0 -> 2, 0.50 -> 0.5)
    String formattedQty = newQty.toStringAsFixed(2);
    if (formattedQty.contains('.')) {
        formattedQty = formattedQty.replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    
    if (unit.isEmpty) {
      return '$formattedQty $rest'.trim();
    } else {
        if (['g', 'kg', 'ml', 'l'].contains(unit.toLowerCase())) {
          return '$formattedQty$unit $rest'.trim(); // No space for metric units (1kg, 500g)
        } else {
          return '$formattedQty $unit $rest'.trim(); // Space for word units (2 thìa, 3 quả)
        }
    }
  }
}
