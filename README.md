# Exercicio 1 de Flutter

Este é o primeiro exercício de Flutter (web) do projeto do Caldonha.
O app é propositalmente simples e didático, com foco em entender a
estrutura básica de uma aplicação Flutter e eventos em UI.

## Funcionalidades
- Título: `Minha Primeira App Flutter`.
- Layout simples e centralizado com `AppBar`.
- Fundo com gradiente sutil (do azul muito claro para branco).
- Nome destacado: `Vitor Caldonha`.
- Botão moderno com animação de hover/press, gradiente e sombra.
- Ao clicar no botão, abre um alerta com duas linhas:
  - `Olá Flutter!`
  - `eu sou o Caldonha`

## Como executar (Web)
Pré-requisitos: Flutter SDK instalado e Chrome disponível.

1. Instale as dependências:
   ```bash
   flutter pub get
   ```
2. Rode em modo web (Chrome):
   ```bash
   flutter run -d chrome --web-port 3000
   ```
3. Acesse no navegador:
   - `http://localhost:3000`

### Dicas úteis
- Hot reload: pressione `r` no terminal.
- Hot restart: pressione `R` no terminal.
- Parar servidor: `q` no terminal.

## Estrutura do projeto
- `lib/main.dart`: código principal da aplicação.
- `web/`: arquivos estáticos (HTML, ícones, manifesto).
- `pubspec.yaml`: dependências e configurações do Flutter.

## Link do repositório
Este projeto será versionado no GitHub em:
`https://github.com/Caldonha/Exercicio-1-de-Flutter.git`

## Objetivo didático
Manter a simplicidade enquanto introduz pequenos toques visuais (gradiente)
e interação (alerta e botão animado), sem fugir do caráter básico do exercício.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
