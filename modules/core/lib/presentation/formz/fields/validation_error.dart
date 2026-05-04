abstract interface class ValidationError {}

class FieldIsEmpty implements ValidationError {
  const FieldIsEmpty();
}
