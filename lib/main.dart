import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(CarnavalApp());
}

class CarnavalApp extends StatelessWidget {
  const CarnavalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'CarnavalAPP', home: CarnavalappHome());
  }
}

class BlocoImagem {
  final String path;
  final String titulo;
  final String data;
  final String descricao;

  BlocoImagem({
    required this.path,
    required this.titulo,
    required this.data,
    required this.descricao,
  });
}

class CarnavalappHome extends StatefulWidget {
  const CarnavalappHome({super.key});

  @override
  State<CarnavalappHome> createState() => _CarnavalappHomeState();
}

class _CarnavalappHomeState extends State<CarnavalappHome> {
  final List<BlocoImagem> _imagens = [
    BlocoImagem(
      path: "images/blocoCalvinHarris.png",
      titulo: "Bloco do Calvin Harris",
      data: "08/02/2026 - às 11h",
      descricao:
          "O Bloco do Calvin Harris mistura a música eletrônica (EDM) com a energia das micaretas de rua. Em vez de samba, o som é guiado por hits como Summer e batidas de sintetizador adaptadas ao Carnaval. O público troca as fantasias tradicionais por um visual rave neon, com óculos escuros e acessórios de LED. É uma opção moderna que atrai quem prefere festivais ao axé, unindo o eletrônico à democracia do asfalto. O evento simboliza a fusão entre a cultura dos grandes festivais mundiais e a tradição dos trios elétricos.",
    ),
    BlocoImagem(
      path: "images/blocoIveteSangalo.png",
      titulo: "Bloco da Ivete Sangalo",
      data: "07/02/2026 - às 9h",
      descricao:
          "O bloco da Ivete Sangalo traz a explosão do axé baiano para as avenidas de São Paulo. Comandado pela Veveta, o desfile é repleto de hits clássicos que fazem a multidão pular sem descanso atrás do trio elétrico. O público mistura abadás tradicionais com o brilho do carnaval paulistano em uma festa para todas as idades. É um dos maiores símbolos da força do carnaval de rua em SP, unindo o Brasil através do ritmo. O evento transforma a capital paulista em um pedaço de Salvador por um dia.",
    ),
  ];

  BlocoImagem _imagemSelecionada = BlocoImagem(
    path: "images/blocoCalvinHarris.png",
    titulo: "Bloco do Calvin Harris",
    data: "08/02/2026 - às 11h",
    descricao:
        "O Bloco do Calvin Harris mistura a música eletrônica (EDM) com a energia das micaretas de rua. Em vez de samba, o som é guiado por hits como Summer e batidas de sintetizador adaptadas ao Carnaval. O público troca as fantasias tradicionais por um visual rave neon, com óculos escuros e acessórios de LED. É uma opção moderna que atrai quem prefere festivais ao axé, unindo o eletrônico à democracia do asfalto. O evento simboliza a fusão entre a cultura dos grandes festivais mundiais e a tradição dos trios elétricos.",
  );

  void _trocarImagem() {
    final indice = Random().nextInt(_imagens.length);
    setState(() {
      _imagemSelecionada = _imagens[indice];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _imagemSelecionada.titulo,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Image.asset(
                _imagemSelecionada.path,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  "${"Data: "}${_imagemSelecionada.data}",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              Text(
                "${"Descrição: "}${_imagemSelecionada.descricao}",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.indigoAccent,
                  ),
                  onPressed: _trocarImagem,
                  child: Text(
                    "Novo Bloco",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
