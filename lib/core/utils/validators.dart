class Validators {
  static String? validateEmptyName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name cannot be empty';
    }
    return null;
  }

  static String? validateQuantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Quantity is required';
    }
    final int? quantity = int.tryParse(value);
    if (quantity == null) {
      return 'Must be a valid number';
    }
    if (quantity < 0) {
      return 'Quantity cannot be negative';
    }
    return null;
  }

  static String? validateThreshold(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Threshold is required';
    }
    final int? threshold = int.tryParse(value);
    if (threshold == null) {
      return 'Must be a valid number';
    }
    if (threshold < 0) {
      return 'Threshold cannot be negative';
    }
    return null;
  }
  
  static String? validateStockOut(String? value, int currentQuantity) {
    final qtyError = validateQuantity(value);
    if (qtyError != null) return qtyError;
    
    final int requested = int.parse(value!);
    if (requested > currentQuantity) {
      return 'Cannot remove more than current stock ($currentQuantity)';
    }
    return null;
  }
}
