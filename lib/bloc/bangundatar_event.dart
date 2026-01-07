abstract class BangundatarEvent {
  const BangundatarEvent();
}

class HitungLuasPressed extends BangundatarEvent {
  final String panjang;
  final String lebar;
  const HitungLuasPressed({required this.panjang, required this.lebar});
}

class HitungKelilingPressed extends BangundatarEvent {
  final String panjang;
  final String lebar;
  const HitungKelilingPressed({required this.panjang, required this.lebar});
}

class ResetPressed extends BangundatarEvent {
  const ResetPressed();
}
