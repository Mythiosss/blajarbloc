class BangundatarState {
  final String hasilText;

  const BangundatarState({required this.hasilText});

  factory BangundatarState.initial() {
    return const BangundatarState(hasilText: "Hasil: -");
  }

  BangundatarState copyWith({String? hasilText}) {
    return BangundatarState(
      hasilText: hasilText ?? this.hasilText,
    );
  }
}
