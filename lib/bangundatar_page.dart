import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/bangundatar_bloc.dart';
import 'bloc/bangundatar_event.dart';
import 'bloc/bangundatar_state.dart';

class BangundatarPage extends StatelessWidget {
  BangundatarPage({super.key});

  final TextEditingController panjangC = TextEditingController();
  final TextEditingController lebarC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BangundatarBloc(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text("Persegi Panjang")),
            body: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Input panjang & lebar
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: TextField(
                            controller: panjangC,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: "Input Panjang",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: lebarC,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Input Lebar",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Tombol Luas & Keliling
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<BangundatarBloc>().add(
                                    HitungLuasPressed(
                                      panjang: panjangC.text,
                                      lebar: lebarC.text,
                                    ),
                                  );
                            },
                            child: const Text("Hitung Luas"),
                          ),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<BangundatarBloc>().add(
                                  HitungKelilingPressed(
                                    panjang: panjangC.text,
                                    lebar: lebarC.text,
                                  ),
                                );
                          },
                          child: const Text("Keliling"),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Text hasil (dari state)
                  BlocBuilder<BangundatarBloc, BangundatarState>(
                    builder: (context, state) {
                      return Text(
                        state.hasilText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 18),
                      );
                    },
                  ),

                  const Spacer(),

                  // Reset di bawah
                  ElevatedButton(
                    onPressed: () {
                      panjangC.clear();
                      lebarC.clear();
                      context.read<BangundatarBloc>().add(const ResetPressed());
                    },
                    child: const Text("Reset"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
