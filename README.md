# Bebedeira com Amigos

Um aplicativo de jogo de festa desenvolvido em Flutter para animar suas reuniões com amigos. O jogo apresenta diversos desafios, perguntas e ações em categorias diferentes para tornar suas festas mais divertidas.

## Sobre o Projeto

Bebedeira com Amigos é um drinking game interativo que oferece uma experiência dinâmica com cartas de diferentes categorias e níveis de dificuldade. O aplicativo conta com uma interface moderna e intuitiva, com animações fluidas e um sistema de cartas que podem ser reveladas através de interação táctil.

video demonstrativo: https://youtube.com/shorts/S87SmhdTO08?feature=share

## Características

### Categorias de Jogo

O aplicativo oferece 7 categorias diferentes de desafios:

- **Eu Nunca**: Perguntas onde quem já fez a ação, bebe
- **Verdade ou Desafio**: Responda honestamente ou encare o gole
- **Desafios Rápidos**: Ações simples e engraçadas para realizar
- **Picante**: Perguntas apimentadas (18+)
- **Party**: Clima de festa e risadas coletivas
- **Regras de Jogo**: Regras persistentes que mudam a dinâmica
- **Votação**: O grupo decide quem bebe

### Níveis de Dificuldade

Cada carta possui um nível de dificuldade claramente identificado:

- **Leve**: Desafios tranquilos e perguntas simples
- **Médio**: Desafios e perguntas mais elaborados
- **Pesado**: Desafios intensos e perguntas mais ousadas

### Funcionalidades

- Interface escura moderna com temas vibrantes
- Animações suaves de transição entre cartas
- Sistema de cartas virando (flip) ao toque
- Navegação por arrastar (swipe) entre cartas
- Cartas embaralhadas aleatoriamente a cada sessão
- Identificação visual de categoria e nível
- Sistema de goles para cada desafio
- Totalmente offline - todos os dados embutidos no app

## Tecnologias Utilizadas

- **Flutter**: Framework principal para desenvolvimento multiplataforma
- **Dart**: Linguagem de programação
- **Material Design 3**: Design system para interface moderna
- **Animações nativas**: AnimationController, TweenAnimationBuilder

## Estrutura do Projeto

```
lib/
  └── main.dart          # Arquivo principal com toda a lógica do app

android/                 # Configurações Android
ios/                     # Configurações iOS
web/                     # Configurações Web
windows/                 # Configurações Windows
linux/                   # Configurações Linux
macos/                   # Configurações macOS
```

## Requisitos

- Flutter SDK 3.9.2 ou superior
- Dart SDK compatível
- Android Studio / VS Code (recomendado)
- Dispositivo Android/iOS ou emulador

## Como Executar

1. Clone o repositório:
```bash
git clone https://github.com/GuilhermeAlves25/Aplicativo-de-brincadeiras-entre-amigos.git
```

2. Entre no diretório do projeto:
```bash
cd Bebedeira_com_amigos
```

3. Instale as dependências:
```bash
flutter pub get
```

4. Execute o aplicativo:
```bash
flutter run
```

## Como Jogar

1. Abra o aplicativo e toque em "COMEÇAR O JOGO"
2. Toque na carta para revelar o desafio ou pergunta
3. Arraste para os lados para ver a próxima carta
4. Siga as instruções de cada carta
5. Beba com responsabilidade

## Aviso Importante

- Idade mínima recomendada: 18 anos
- Beba com responsabilidade
- Não dirija após consumir bebidas alcoólicas
- Respeite os limites de todos os participantes
- O jogo pode ser adaptado para versões não-alcoólicas

## Arquitetura do Código

O projeto utiliza uma arquitetura simples e eficiente:

### Modelos de Dados

- **GameData**: Agregador principal contendo categorias e cartas
- **Categoria**: Representa cada categoria de jogo
- **Carta**: Representa cada carta individual com suas propriedades

### Serviços

- **GameService**: Responsável por carregar e processar os dados do jogo

### Telas

- **HomePage**: Tela inicial com botão de início
- **GameScreen**: Tela principal do jogo com sistema de cartas
- **_GameCard**: Widget de carta individual com animação de flip

## Dados do Jogo

Os dados do jogo (cartas, categorias e regras) estão embutidos no código através de uma string JSON, facilitando a distribuição e eliminando a necessidade de arquivos externos ou conexão com internet.

## Customização

Para adicionar novas cartas ou categorias, edite a constante `jsonDataString` no arquivo `main.dart`. A estrutura JSON suporta:

- Múltiplas categorias
- Diferentes tipos de carta (eu_nunca, verdade, desafio, voto, etc.)
- Níveis de dificuldade customizados
- Sistema flexível de goles

## Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/NovaFeature`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/NovaFeature`)
5. Abrir um Pull Request

## Licença

Este projeto é distribuído sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## Contato

Guilherme Alves - [@GuilhermeAlves25](https://github.com/GuilhermeAlves25)

Link do Projeto: [https://github.com/GuilhermeAlves25/Aplicativo-de-brincadeiras-entre-amigos](https://github.com/GuilhermeAlves25/Aplicativo-de-brincadeiras-entre-amigos)

## Agradecimentos

Desenvolvido com Flutter para proporcionar momentos divertidos entre amigos.
