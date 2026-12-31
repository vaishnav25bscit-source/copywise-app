abstract final class CopyWiseValidators {
  static String? title(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Enter a short title for this snippet';
    if (trimmed.length > 60) return 'Title must be 60 characters or fewer';
    return null;
  }

  static String? content(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Snippet content cannot be empty';
    return null;
  }
}
