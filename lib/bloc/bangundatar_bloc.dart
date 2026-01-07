import 'package:flutter_bloc/flutter_bloc.dart';
import 'bangundatar_event.dart';
import 'bangundatar_state.dart';

class BangundatarBloc extends Bloc<BangundatarEvent, BangundatarState> {
  
  BangundatarBloc() : super(BangundatarState.initial()) {
    on<HitungLuasPressed>(_onHitungLuas);
    on<HitungKelilingPressed>(_onHitungKeliling);
    on<ResetPressed>(_onReset);
  }
  
  void _onHitungLuas(HitungLuasPressed event, Emitter<BangundatarState> emit) {
    // Parse input dari String yang dikirim event
    final panjang = double.tryParse(event.panjang.trim());
    final lebar = double.tryParse(event.lebar.trim());
    
    // Validasi input
    if (panjang == null || lebar == null) {
      emit(state.copyWith(hasilText: "Hasil: Input tidak valid!"));
      return;
    }
    
    if (panjang <= 0 || lebar <= 0) {
      emit(state.copyWith(hasilText: "Hasil: Nilai harus lebih dari 0!"));
      return;
    }
    
    // Hitung luas persegi panjang
    final luas = panjang * lebar;
    emit(state.copyWith(hasilText: "Hasil: Luas = ${luas.toStringAsFixed(2)} cm²"));
  }

  void _onHitungKeliling(
      HitungKelilingPressed event, Emitter<BangundatarState> emit) {
    final panjang = double.tryParse(event.panjang.trim());
    final lebar = double.tryParse(event.lebar.trim());
    
    if (panjang == null || lebar == null) {
      emit(state.copyWith(hasilText: "Hasil: Input tidak valid!"));
      return;
    }
    
    if (panjang <= 0 || lebar <= 0) {
      emit(state.copyWith(hasilText: "Hasil: Nilai harus lebih dari 0!"));
      return;
    }
    
    final keliling = 2 * (panjang + lebar);
    emit(state.copyWith(hasilText: "Hasil: Keliling = ${keliling.toStringAsFixed(2)} cm"));
  }

  void _onReset(ResetPressed event, Emitter<BangundatarState> emit) {
    emit(BangundatarState.initial());
  }
}