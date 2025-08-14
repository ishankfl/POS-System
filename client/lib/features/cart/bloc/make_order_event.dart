// ignore_for_file: public_member_api_docs, sort_constructors_first
abstract class MakeOrderEvent {}

class MakeOrderBtnClicked extends MakeOrderEvent {
  final int discountPercent;
  final String fullName;
  MakeOrderBtnClicked({
    required this.discountPercent,
    required this.fullName,
  });
}
