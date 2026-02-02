import 'package:flutter/material.dart';

class PersonagemDetalhesPage extends StatelessWidget {
  // Aqui está o segredo: essa tela PRECISA receber os dados do personagem
  // É um mapa (JSON) com chaves String e valores dinâmicos.
  final Map<String, dynamic> personagemData;

  const PersonagemDetalhesPage({super.key, required this.personagemData});

  @override
  Widget build(BuildContext context) {
    // Extraindo os dados para variáveis para ficar mais fácil usar
    final String nome = personagemData['nome'] ?? 'Nome Desconhecido';
    // A idade vem como número do Java, convertemos para String para exibir
    final String idade = personagemData['idade']?.toString() ?? '?';
    final String historia = personagemData['historia'] ?? 'Sem história registrada.';

    return Scaffold(
      appBar: AppBar(
        title: Text(nome), // O título da barra é o nome do personagem
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      // Usamos SingleChildScrollView para a tela rolar se a história for grande
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Alinha tudo à esquerda
          children: [
            // --- Cabeçalho com Ícone e Nome ---
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.green.shade100,
                    child: Text(
                      nome[0], // Primeira letra do nome
                      style: TextStyle(fontSize: 40, color: Colors.green.shade800),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    nome,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade900,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- Card da Idade ---
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    const Icon(Icons.cake, color: Colors.green),
                    const SizedBox(width: 12),
                    Text(
                      "Idade:",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "$idade anos",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // --- Seção da História ---
            Text(
              "História",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Divider(), // Uma linha para separar
            const SizedBox(height: 8),
            // O Text suporta textos longos e quebra linha automaticamente
            Text(
              historia,
              style: const TextStyle(fontSize: 16, height: 1.5), // height dá um espaçamento entre linhas
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}