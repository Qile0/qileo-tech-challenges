part of 'basket_bloc.dart';

enum BasketStatus { idle, confirming, success, failure }

final class BasketState extends Equatable {
  final List<BasketLine> lines;
  final BasketStatus status;
  final Booking? booking;
  final String? errorMessage;

  const BasketState({
    required this.lines,
    this.status = BasketStatus.idle,
    this.booking,
    this.errorMessage,
  });

  factory BasketState.initial() => const BasketState(lines: []);

  double get total => lines.fold(0, (sum, line) => sum + line.lineTotal);

  int get ticketCount => lines.fold(0, (sum, line) => sum + line.quantity);

  BasketState copyWith({
    List<BasketLine>? lines,
    BasketStatus? status,
    Booking? booking,
    String? errorMessage,
  }) {
    return BasketState(
      lines: lines ?? this.lines,
      status: status ?? this.status,
      booking: booking ?? this.booking,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [lines, status, booking, errorMessage];
}
