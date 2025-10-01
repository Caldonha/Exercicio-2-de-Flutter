# Exercicio 2 de Flutter — Contador Inteligente

Este exercício trabalha estado e funções básicas em Flutter Web.

## Objetivo
Construir um contador que inicia em 0, possua controles de incremento e
decremento, nunca permita valores negativos, exiba uma mensagem especial
ao chegar a 100 e tenha um botão de reset.

## Funcionalidades principais
- Inicia em 0.
- Botões: `+1`, `-1`, `+5`, `-5` e `Reset`.
- Não permite números negativos (clamp em 0).
- Mensagem especial ao atingir `100`.
- Cor do número muda: verde para positivo, vermelho para `0`.

## Extras
- Vibração (Web) + aviso visual ao atingir marcos `10`, `50` e `100`.

## Como executar (Web)
Pré-requisitos: Flutter SDK instalado e navegador (Edge ou Chrome).

1. Instale as dependências:
   ```bash
   flutter pub get
   ```
2. Executar (Edge recomendado):
   ```bash
   flutter run -d edge --web-port 3000
   ```
   Alternativa (Chrome):
   ```bash
   flutter run -d chrome --web-port 3000
   ```
3. Acesse no navegador:
   - `http://localhost:3000`

### Caso encontre erro de conexão (AppConnectionException)
Alguns ambientes bloqueiam o websocket do serviço de debug. Use o modo web-server:

```bash
flutter clean
flutter pub get
flutter run -d web-server --web-port 3000
```

Abra `http://localhost:3000`. Observação: no dispositivo `web-server`, o debug completo requer a extensão Dart Debug Chrome; prefira Edge/Chrome quando possível.

### Dicas úteis
- Hot reload: pressione `r` no terminal.
- Hot restart: pressione `R` no terminal.
- Parar servidor: `q` no terminal.

## Estrutura do projeto
- `lib/main.dart`: tela do Contador Inteligente e lógica de estado.
- `web/`: arquivos estáticos (HTML, ícones, manifesto).
- `pubspec.yaml`: dependências e configurações do Flutter.

## Link do repositório
`https://github.com/Caldonha/Exercicio-2-de-Flutter.git`

## Observações
- Vibração usa `navigator.vibrate` via Web; em ambientes sem suporte, um
  `SnackBar` indica o marco atingido.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
