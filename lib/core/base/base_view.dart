// Base View contract for MVP pattern
// All views should implement this interface
abstract class BaseView {
  void showLoading();
  void hideLoading();
  void showError(String message);
  void showSuccess(String message);
}
