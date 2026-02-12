import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

void main() {
  runApp(const MyApp());
}

/// Global keys para os widgets do showcase
final GlobalKey _buttonOneKey = GlobalKey();
final GlobalKey _buttonTwoKey = GlobalKey();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShowcaseView Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    /// Registra o ShowcaseView com as configurações globais
    ShowcaseView.register(
      onComplete: (index, key) {
        log('onComplete: $index, $key');
      },
      onStart: (index, key) {
        log('onStart: $index, $key');
      },
      globalTooltipActionConfig: const TooltipActionConfig(
        position: TooltipActionPosition.inside,
        alignment: MainAxisAlignment.spaceBetween,
      ),
      globalTooltipActions: [
        /// Esconde o botão "Anterior" no primeiro showcase
        TooltipActionButton(
          type: TooltipDefaultActionType.previous,
          borderRadius: BorderRadius.circular(6),
          backgroundColor: Colors.blueAccent,
          textStyle: const TextStyle(color: Colors.white70, fontSize: 14),
          hideActionWidgetForShowcase: [_buttonOneKey],
        ),

        /// Esconde o botão "Próximo" no último showcase
        TooltipActionButton(
          type: TooltipDefaultActionType.next,
          backgroundColor: Colors.blue,
          borderRadius: BorderRadius.circular(6),
          textStyle: const TextStyle(color: Colors.white70, fontSize: 14),
          hideActionWidgetForShowcase: [_buttonTwoKey],
        ),

        /// Botão "Finalizar" — aparece apenas no último showcase
        TooltipActionButton(
          type: TooltipDefaultActionType.skip,
          borderRadius: BorderRadius.circular(6),
          backgroundColor: Colors.blueGrey,
          name: 'Finalizar',
          textStyle: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
          hideActionWidgetForShowcase: [_buttonOneKey],
        ),
      ],
    );
  }

  @override
  void dispose() {
    ShowcaseView.get().unregister();
    super.dispose();
  }

  void _startTutorial() {
    ShowcaseView.get().startShowCase([_buttonOneKey, _buttonTwoKey]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('ShowcaseView'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Olá, usuário, esse é um aplicativo para mostrar a lib ShowcaseView',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 32),
            Showcase(
              key: _buttonOneKey,
              title: 'Botão 1',
              description:
                  'Este é o primeiro botão do aplicativo.\nClique no botão abaixo para avançar para o próximo passo do tutorial.',
              titleTextStyle: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              descTextStyle: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.5,
              ),
              tooltipBackgroundColor: Colors.transparent,
              tooltipBorderRadius: BorderRadius.circular(16),
              tooltipPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              overlayColor: Color(0xFF2D2D2D),
              overlayOpacity: 0.95,
              targetPadding: const EdgeInsets.all(12),
              targetBorderRadius: BorderRadius.circular(16),
              disableDefaultTargetGestures: true,
              child: ElevatedButton(
                onPressed: () {
                  log('Botão 1 pressionado');
                  ShowcaseView.get().next();
                },
                child: const Text('Botão 1'),
              ),
            ),
            const SizedBox(height: 16),
            Showcase(
              key: _buttonTwoKey,
              title: 'Botão 2',
              description:
                  'Este é o segundo botão do aplicativo.\nClique no botão abaixo para executar a ação e finalizar.',
              titleTextStyle: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              descTextStyle: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.5,
              ),
              tooltipBackgroundColor: Colors.transparent,
              tooltipBorderRadius: BorderRadius.circular(16),
              tooltipPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              overlayColor: Color(0xFF2D2D2D),
              overlayOpacity: 0.95,
              targetPadding: const EdgeInsets.all(12),
              targetBorderRadius: BorderRadius.circular(16),
              disableDefaultTargetGestures: true,
              child: ElevatedButton(
                onPressed: () {
                  log('Botão 2 pressionado');
                  ShowcaseView.get().dismiss();
                },
                child: const Text('Botão 2'),
              ),
            ),
            const SizedBox(height: 32),
            OutlinedButton.icon(
              onPressed: _startTutorial,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Iniciar Tutorial'),
            ),
          ],
        ),
      ),
    );
  }
}
