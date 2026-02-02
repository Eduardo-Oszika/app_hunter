import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'main.dart';
import 'personagem_detalhes_page.dart';

class PersonagensPage extends StatefulWidget {
  const PersonagensPage({super.key});

  @override
  State<PersonagensPage> createState() => _PersonagensPageState();
}

class _PersonagensPageState extends State<PersonagensPage> {
  List<dynamic> _personagens = [];
  bool _isLoading = true;
  String _erro = '';

  // ⚠️ O MESMO IP DO LOGIN (Se mudou porta, mude aqui)
  final String baseUrl = "https://personagem-7d0d.onrender.com"; 

  @override
  void initState() {
    super.initState();
    _buscarPersonagens();
  }

  Future<void> _buscarPersonagens() async {
    try {
      // 1. Recupera o Token salvo no Login
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('jwt_token');

      if (token == null) {
        // Se não tem token, chuta o usuário pro login
        _logout();
        return;
      }

      // 2. Chama o Back-end enviando o Token no Header
      final url = Uri.parse('$baseUrl/personagens');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token', // <--- O PULO DO GATO 🐱
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          _personagens = jsonDecode(response.body); // O Java mandou a lista!
          _isLoading = false;
        });
      } else {
        setState(() {
          _erro = 'Erro ao carregar: ${response.statusCode}';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _erro = 'Erro de conexão: $e';
        _isLoading = false;
      });
    }
  }

  void _logout() {
    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(builder: (context) => const LoginPage())
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Personagens HxH"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.exit_to_app), onPressed: _logout)
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _erro.isNotEmpty
              ? Center(child: Text(_erro, style: const TextStyle(color: Colors.red)))
              : ListView.builder(
                  itemCount: _personagens.length,
                  itemBuilder: (context, index) {
                    final p = _personagens[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green.shade100,
                          child: Text(p['nome']?[0] ?? '?'),
                        ),
                        title: Text(p['nome'] ?? 'Sem nome', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("idade: ${p['idade'] ?? '?'}"),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PersonagemDetalhesPage(personagemData: p),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}