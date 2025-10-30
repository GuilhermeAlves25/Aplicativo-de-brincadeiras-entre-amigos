import 'dart:convert';
import 'dart:math' as math; // Para embaralhar e para a animação
import 'package:flutter/material.dart';

// --- CONTEÚDO DO JSON ---
// O conteúdo do seu 'dados_perguntas.json' é embutido aqui
// para que o app funcione em um único arquivo.
const String jsonDataString = """
{
  "meta": {
    "nome": "Bebedeira com Amigos",
    "versao": "1.0",
    "idioma": "pt-BR",
    "descricao": "Perguntas e desafios para drinking games com categorias e níveis."
  },
  "categorias": [
    {
      "id": "eu_nunca",
      "nome": "Eu Nunca",
      "descricao": "Quem já fez, bebe!"
    },
    {
      "id": "verdade_ou_desafio",
      "nome": "Verdade ou Desafio",
      "descricao": "Responda honestamente ou encare o gole."
    },
    {
      "id": "desafios_rapidos",
      "nome": "Desafios Rápidos",
      "descricao": "Ações simples e engraçadas."
    },
    {
      "id": "picante",
      "nome": "Picante",
      "descricao": "Perguntas apimentadas (18+)."
    },
    {
      "id": "party",
      "nome": "Party",
      "descricao": "Clima de festa e risadas."
    },
    {
      "id": "regras",
      "nome": "Regras de Jogo",
      "descricao": "Regras persistentes que mudam a dinâmica."
    },
    {
      "id": "votacao",
      "nome": "Votação",
      "descricao": "O grupo decide quem bebe."
    }
  ],
  "cartas": [
    {
      "id": "en_001",
      "categoria": "eu_nunca",
      "nivel": "leve",
      "tipo": "eu_nunca",
      "texto": "Eu nunca perdi o horário por causa de ressaca.",
      "goles": 1
    },
    {
      "id": "en_002",
      "categoria": "eu_nunca",
      "nivel": "leve",
      "tipo": "eu_nunca",
      "texto": "Eu nunca mandei mensagem para a pessoa errada por engano.",
      "goles": 1
    },
    {
      "id": "en_003",
      "categoria": "eu_nunca",
      "nivel": "medio",
      "tipo": "eu_nunca",
      "texto": "Eu nunca fugi sem pagar uma conta (mesmo que pequena).",
      "goles": 2
    },
    {
      "id": "en_004",
      "categoria": "eu_nunca",
      "nivel": "pesado",
      "tipo": "eu_nunca",
      "texto": "Eu nunca beijei mais de uma pessoa na mesma noite.",
      "goles": 2
    },
    {
      "id": "vd_001",
      "categoria": "verdade_ou_desafio",
      "nivel": "leve",
      "tipo": "verdade",
      "texto": "Qual foi a última vez que você riu até chorar?",
      "goles_se_pular": 1
    },
    {
      "id": "vd_002",
      "categoria": "verdade_ou_desafio",
      "nivel": "medio",
      "tipo": "verdade",
      "texto": "Qual o maior mico que você já pagou em público?",
      "goles_se_pular": 2
    },
    {
      "id": "vd_003",
      "categoria": "verdade_ou_desafio",
      "nivel": "pesado",
      "tipo": "verdade",
      "texto": "Qual segredo você nunca contou a ninguém aqui?",
      "goles_se_pular": 3
    },
    {
      "id": "vd_004",
      "categoria": "verdade_ou_desafio",
      "nivel": "leve",
      "tipo": "desafio",
      "texto": "Fale o alfabeto de trás para frente. Errou? Beba 2 goles.",
      "goles_penalidade": 2
    },
    {
      "id": "vd_005",
      "categoria": "verdade_ou_desafio",
      "nivel": "medio",
      "tipo": "desafio",
      "texto": "Envie um emoji aleatório para o último contato fixado. Se recusar, beba 3 goles.",
      "goles_penalidade": 3
    },
    {
      "id": "vd_006",
      "categoria": "verdade_ou_desafio",
      "nivel": "pesado",
      "tipo": "desafio",
      "texto": "Troque de lugar com a pessoa à sua direita por 1 rodada e imite ela. Se recusar, beba 3.",
      "goles_penalidade": 3
    },
    {
      "id": "dr_001",
      "categoria": "desafios_rapidos",
      "nivel": "leve",
      "tipo": "acao",
      "texto": "Tire uma selfie com todos fazendo careta. Quem não aparecer, bebe 1.",
      "goles_afetados": "quem_nao_participar:1"
    },
    {
      "id": "dr_002",
      "categoria": "desafios_rapidos",
      "nivel": "leve",
      "tipo": "acao",
      "texto": "Fale um trava-língua sem errar. Errou, bebe 1.",
      "goles_penalidade": 1
    },
    {
      "id": "dr_003",
      "categoria": "desafios_rapidos",
      "nivel": "medio",
      "tipo": "acao",
      "texto": "Dê 3 voltas na mesa em 10 segundos. Não conseguiu, bebe 2.",
      "goles_penalidade": 2
    },
    {
      "id": "dr_004",
      "categoria": "desafios_rapidos",
      "nivel": "pesado",
      "tipo": "acao",
      "texto": "Cante o refrão de uma música escolhida pelo grupo. Se recusar, beba 3.",
      "goles_penalidade": 3
    },
    {
      "id": "pc_001",
      "categoria": "picante",
      "nivel": "medio",
      "tipo": "verdade",
      "texto": "Qual foi a cantada mais sem noção que você já usou ou recebeu?",
      "goles_se_pular": 2,
      "restricao": "18+"
    },
    {
      "id": "pc_002",
      "categoria": "picante",
      "nivel": "pesado",
      "tipo": "eu_nunca",
      "texto": "Eu nunca mandei mensagem no madrugada arrependi depois.",
      "goles": 2,
      "restricao": "18+"
    },
    {
      "id": "pc_003",
      "categoria": "picante",
      "nivel": "pesado",
      "tipo": "verdade",
      "texto": "Quem aqui você acha que beija melhor? Justifique ou beba 3.",
      "goles_se_pular": 3,
      "restricao": "18+"
    },
    {
      "id": "py_001",
      "categoria": "party",
      "nivel": "leve",
      "tipo": "acao",
      "texto": "Todos brindam! Cada um bebe 1 gole.",
      "goles_afetados": "todos:1"
    },
    {
      "id": "py_002",
      "categoria": "party",
      "nivel": "leve",
      "tipo": "acao",
      "texto": "O dono do celular com menos bateria bebe 2 goles.",
      "goles_afetados": "escolhido:2"
    },
    {
      "id": "py_003",
      "categoria": "party",
      "nivel": "medio",
      "tipo": "acao",
      "texto": "Quem estiver usando meias coloridas distribui 3 goles entre os outros.",
      "goles_distribuir": 3
    },
    {
      "id": "py_004",
      "categoria": "party",
      "nivel": "pesado",
      "tipo": "acao",
      "texto": "Todos com nome começando com A–M bebem 2 goles.",
      "goles_afetados": "subset:2"
    },
    {
      "id": "rg_001",
      "categoria": "regras",
      "nivel": "leve",
      "tipo": "regra",
      "texto": "Regra: A partir de agora, não pode dizer 'beber'. Quem disser, bebe 1.",
      "duracao": "3_rodadas"
    },
    {
      "id": "rg_002",
      "categoria": "regras",
      "nivel": "medio",
      "tipo": "regra",
      "texto": "Regra: Todos devem falar rimando. Quem esquecer, bebe 1.",
      "duracao": "2_rodadas"
    },
    {
      "id": "rg_003",
      "categoria": "regras",
      "nivel": "pesado",
      "tipo": "regra",
      "texto": "Regra: Toda vez que alguém rir alto, a pessoa à esquerda bebe 1.",
      "duracao": "ate_cancelar"
    },
    {
      "id": "vt_001",
      "categoria": "votacao",
      "nivel": "leve",
      "tipo": "voto",
      "texto": "Vote: Quem tem a melhor história de viagem? Vencedor escolhe alguém para beber 2.",
      "efeito": "vencedor_indica:2"
    },
    {
      "id": "vt_002",
      "categoria": "votacao",
      "nivel": "medio",
      "tipo": "voto",
      "texto": "Vote: Quem provavelmente chegaria atrasado no próprio casamento?",
      "efeito": "escolhido_bebe:2"
    },
    {
      "id": "vt_003",
      "categoria": "votacao",
      "nivel": "pesado",
      "tipo": "voto",
      "texto": "Vote: Quem é o mais competitivo do grupo?",
      "efeito": "escolhido_bebe:3"
    }
  ],
  "sugestoes_uso": {
    "idade_minima": 18,
    "aviso": "Beba com responsabilidade. Não dirija após beber.",
    "modos": [
      "Clássico: vire cartas aleatórias",
      "Custom: filtre por categoria e nível",
      "Maratona: adicione 1 regra a cada 3 rodadas"
    ]
  }
}
""";

// --- Ponto de Entrada Principal ---
void main() {
  runApp(const MyApp());
}

// --- App Principal e Tema ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bebedeira com Amigos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212), // Fundo escuro
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purpleAccent, // Cor de destaque vibrante
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          displaySmall: TextStyle(
              fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
          headlineMedium: TextStyle(
              fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white),
          bodyLarge: TextStyle(fontSize: 18, color: Colors.white70, height: 1.4),
          labelMedium: TextStyle(
              fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        cardTheme: CardThemeData( // Correção: CardTheme -> CardThemeData
          color: const Color(0xFF1E1E1E), // Cor do cartão
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

// --- Modelos de Dados ---

/// Agregador para todos os dados do jogo.
class GameData {
  final Map<String, Categoria> categorias;
  final List<Carta> cartas;

  GameData({required this.categorias, required this.cartas});

  factory GameData.fromJson(Map<String, dynamic> json) {
    var categoriasList = (json['categorias'] as List)
        .map((cat) => Categoria.fromJson(cat))
        .toList();
    // Cria um mapa para busca fácil de categorias
    var categoriasMap = {for (var cat in categoriasList) cat.id: cat};

    var cartasList = (json['cartas'] as List)
        .map((carta) => Carta.fromJson(carta))
        .toList();

    return GameData(
      categorias: categoriasMap,
      cartas: cartasList,
    );
  }
}

/// Modelo para uma Categoria.
class Categoria {
  final String id;
  final String nome;
  final String descricao;

  Categoria({required this.id, required this.nome, required this.descricao});

  factory Categoria.fromJson(Map<String, dynamic> json) {
    return Categoria(
      id: json['id'],
      nome: json['nome'],
      descricao: json['descricao'],
    );
  }
}

/// Modelo para uma Carta (pergunta/desafio).
class Carta {
  final String id;
  final String categoriaId;
  final String nivel;
  final String tipo;
  final String texto;
  final int goles; // Lógica de goles simplificada

  Carta({
    required this.id,
    required this.categoriaId,
    required this.nivel,
    required this.tipo,
    required this.texto,
    required this.goles,
  });

  factory Carta.fromJson(Map<String, dynamic> json) {
    // Helper para extrair a quantidade de goles de campos variados
    int parseGoles() {
      if (json.containsKey('goles')) return json['goles'] as int;
      if (json.containsKey('goles_se_pular')) {
        return json['goles_se_pular'] as int;
      }
      if (json.containsKey('goles_penalidade')) {
        return json['goles_penalidade'] as int;
      }
      // Valor padrão se nenhum campo de gole for encontrado
      return 1;
    }

    return Carta(
      id: json['id'],
      categoriaId: json['categoria'],
      nivel: json['nivel'],
      tipo: json['tipo'],
      texto: json['texto'],
      goles: parseGoles(),
    );
  }
}

// --- Serviço de Carregamento ---

/// Simula o carregamento dos dados do JSON.
class GameService {
  Future<GameData> loadGameData() async {
    // Simula um pequeno atraso, como se estivesse carregando um arquivo
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      final Map<String, dynamic> jsonMap = json.decode(jsonDataString);
      return GameData.fromJson(jsonMap);
    } catch (e) {
      // ignore: avoid_print
      print("Erro ao carregar ou processar o JSON: $e");
      rethrow;
    }
  }
}

// --- Tela Inicial (HomePage) ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _startGame(BuildContext context) {
    // Navega para a tela de jogo
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const GameScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animação de entrada sutil para o título
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, (1.0 - value) * 20),
                      child: child,
                    ),
                  );
                },
                child: Text(
                  "Bebedeira com Amigos",
                  style: Theme.of(context).textTheme.displaySmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "O jogo de festa para animar sua noite!",
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: Colors.white54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              // Botão de início com animação
              _AnimatedStartButton(
                onPressed: () => _startGame(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget de botão "Começar" com animação de pulso.
class _AnimatedStartButton extends StatefulWidget {
  final VoidCallback onPressed;
  const _AnimatedStartButton({required this.onPressed});

  @override
  State<_AnimatedStartButton> createState() => _AnimatedStartButtonState();
}

class _AnimatedStartButtonState extends State<_AnimatedStartButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true); // Repete a animação (vai e volta)

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: ElevatedButton.icon(
        onPressed: widget.onPressed,
        icon: const Icon(Icons.play_arrow_rounded),
        label: const Text("COMEÇAR O JOGO"),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}

// --- Tela do Jogo (GameScreen) ---
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameService _gameService = GameService();
  late Future<GameData> _gameDataFuture;
  List<Carta> _shuffledCartas = [];
  Map<String, Categoria> _categorias = {};

  @override
  void initState() {
    super.initState();
    _gameDataFuture = _loadAndShuffleData();
  }

  // Carrega os dados e já embaralha a lista de cartas
  Future<GameData> _loadAndShuffleData() async {
    final data = await _gameService.loadGameData();
    _shuffledCartas = List.from(data.cartas)..shuffle(math.Random());
    _categorias = data.categorias;
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bebedeira com Amigos"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: FutureBuilder<GameData>(
        future: _gameDataFuture,
        builder: (context, snapshot) {
          // --- Estados de Carregamento ---
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Erro ao carregar: ${snapshot.error}"));
          }
          if (!snapshot.hasData || _shuffledCartas.isEmpty) {
            return const Center(child: Text("Nenhuma carta encontrada."));
          }

          // --- Dados Carregados: Exibe o Jogo ---
          return Column(
            children: [
              Expanded(
                // PageView permite arrastar para os lados
                child: PageView.builder(
                  itemCount: _shuffledCartas.length,
                  itemBuilder: (context, index) {
                    final carta = _shuffledCartas[index];
                    final categoria = _categorias[carta.categoriaId];
                    // A animação de transição entre cartas é o próprio PageView
                    return _GameCard(
                      carta: carta,
                      categoria: categoria,
                    );
                  },
                ),
              ),
              // Dica de "arraste para o lado"
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_back_ios, size: 14, color: Colors.white38),
                    SizedBox(width: 8),
                    Text(
                      "Arraste para a próxima carta",
                      style: TextStyle(color: Colors.white38, fontSize: 14),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white38),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}

// --- Widget da Carta com Animação ---
class _GameCard extends StatefulWidget {
  final Carta carta;
  final Categoria? categoria;

  const _GameCard({required this.carta, this.categoria});

  @override
  State<_GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<_GameCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  bool _isFront = true; // A carta começa virada para baixo (mostrando a frente)

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOutCubic),
    );

    // Reseta a carta para a frente quando o widget é reutilizado pelo PageView
    _flipController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  // Função para virar a carta ao ser tocada
  void _flipCard() {
    if (_flipController.isAnimating) return;
    if (_isFront) {
      _flipController.forward();
    } else {
      _flipController.reverse();
    }
    _isFront = !_isFront;
  }

  // Helper para definir a cor baseada no nível
  Color _getColorForNivel(String nivel) {
    switch (nivel) {
      case 'leve':
        return Colors.green;
      case 'medio':
        return Colors.orange;
      case 'pesado':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // Helper para formatar o texto de goles
  String _getGolesText() {
    final goles = widget.carta.goles;
    if (widget.carta.tipo == 'eu_nunca') {
      return "Quem já fez, bebe $goles";
    }
    if (goles > 1) {
      return "Beba $goles goles";
    }
    // Lógica para 'goles_afetados' e outros pode ser adicionada aqui
    return "Beba $goles gole";
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: _flipCard,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: AnimatedBuilder(
          animation: _flipAnimation,
          builder: (context, child) {
            final isFrontSide = _flipAnimation.value < 0.5;
            // Aplica a rotação 3D
            final transform = Matrix4.identity()
              ..setEntry(3, 2, 0.001) // Adiciona perspectiva
              ..rotateY(math.pi * _flipAnimation.value);

            return Transform(
              transform: transform,
              alignment: Alignment.center,
              child: isFrontSide
                  ? _buildCardFront(textTheme) // Lado "Frente" (virado p/ baixo)
                  : Transform(
                      // Des-inverte o conteúdo da parte de trás
                      transform: Matrix4.identity()..rotateY(math.pi),
                      alignment: Alignment.center,
                      child: _buildCardBack(textTheme), // Lado "Trás" (conteúdo)
                    ),
            );
          },
        ),
      ),
    );
  }

  /// Constrói a FRENTE da carta (o lado "fechado")
  Widget _buildCardFront(TextTheme textTheme) {
    return Card(
      elevation: 8,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          // Gradiente elegante
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.8),
              Theme.of(context).colorScheme.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.categoria?.nome.toUpperCase() ?? "JOGO",
              style: textTheme.labelMedium?.copyWith(
                color: Colors.white.withOpacity(0.8),
                letterSpacing: 1.2,
              ),
            ),
            const Expanded(
              child: Center(
                child: Icon(
                  Icons.wine_bar_rounded, // Ícone temático
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),
            Text(
              "Toque para revelar",
              style: textTheme.bodyLarge?.copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  /// Constrói o VERSO da carta (o conteúdo)
  Widget _buildCardBack(TextTheme textTheme) {
    final nivelColor = _getColorForNivel(widget.carta.nivel);

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabeçalho: Categoria e Nível
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.categoria?.nome.toUpperCase() ?? "CATEGORIA",
                  style: textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    letterSpacing: 1.1,
                  ),
                ),
                // Tag de Nível colorida
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: nivelColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: nivelColor, width: 1),
                  ),
                  child: Text(
                    widget.carta.nivel.toUpperCase(),
                    style: textTheme.labelMedium?.copyWith(
                      color: nivelColor,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),

            // Conteúdo Principal: Texto do desafio
            Expanded(
              child: Center(
                child: SingleChildScrollView( // Permite rolar se o texto for longo
                  child: Text(
                    widget.carta.texto,
                    style: textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            // Rodapé: Goles
            const Divider(),
            const SizedBox(height: 16),
            Center(
              child: Text(
                _getGolesText().toUpperCase(),
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

