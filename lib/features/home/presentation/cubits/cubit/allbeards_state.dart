part of 'allbeards_cubit.dart';

@immutable
sealed class AllbeardsState {}

final class AllbeardsInitial extends AllbeardsState {}
final class AllbeardsLoading extends AllbeardsState {}
final class AllbeardsSuccess extends AllbeardsState {
  final List<Pet> pets;
  bool isCashed = false;
  AllbeardsSuccess(this.pets);
}
final class AllbeardsFailure extends AllbeardsState {
  final String errorMessage;
  AllbeardsFailure(this.errorMessage);
}