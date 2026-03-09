import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ViagemViajada()));

class ViagemViajada extends StatelessWidget {
  const ViagemViajada({super.key});

  @override
  Widget build(BuildContext context) {
    const String tituloApp = "Flutter layout demo";
    return MaterialApp(
      title: tituloApp,
      home: Scaffold(
        appBar: AppBar(title: const Text(tituloApp)),
        body: const SingleChildScrollView(
          child: Column(
            children: [
              HeroImage(image: "assets/images/siria.webp"),
              BlocoLocalizacao(nomeDolocal: "Síria", localizacao: "Ásia"),
              ButtonSection(),
              TextSection(
                description:
                    'A Síria é um país no sudoeste asiático, situado na costa oriental do Mar Mediterrâneo. '
                    'Possui uma história riquíssima, abrigando algumas das cidades mais antigas do mundo, '
                    'como Damasco e Aleppo. O país apresenta uma diversidade de paisagens, '
                    'desde planícies férteis até montanhas e áreas desérticas.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeroImage extends StatelessWidget {
  const HeroImage({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}

class BlocoLocalizacao extends StatelessWidget {
  const BlocoLocalizacao({
    super.key,
    required this.nomeDolocal,
    required this.localizacao,
  });
  final String nomeDolocal;
  final String localizacao;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    nomeDolocal,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  localizacao,
                  style: const TextStyle(color: Colors.blueGrey),
                ),
              ],
            ),
          ),
          const Icon(Icons.star, color: Colors.red),
          const Text("777"),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ButtonWithText(color: color, icon: Icons.call, label: 'LIGAR'),
        ButtonWithText(color: color, icon: Icons.near_me, label: 'ROTA'),
        ButtonWithText(color: color, icon: Icons.share, label: 'COMPARTILHAR'),
      ],
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}
