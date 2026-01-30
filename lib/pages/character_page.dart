import 'package:flutter/material.dart';
import 'package:pertemuan_12/models/character.dart';
import 'package:pertemuan_12/services/character_service.dart';
import 'package:pertemuan_12/widgets/character_card.dart';

class CharacterPage extends StatefulWidget {
  const CharacterPage({super.key});

  @override
  State<CharacterPage> createState() => _CharacterPageState();
}

class _CharacterPageState extends State<CharacterPage> {
  final CharacterService characterService = CharacterService();

  bool isLoading = true;
  String errorMessage = "";

  List<Character> characters = [];

  Future<void> getCharacters() async {
    try {
      characters = await characterService.getCharacter();
    } catch (e) {
      errorMessage = 'Gagal mengambil data karakter Tenki no Ko';
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getCharacters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Tenki no Ko (Weathering With You)',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_off,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        errorMessage,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: characters.length,
                  itemBuilder: (context, index) {
                    return CharacterCard(character: characters[index]);
                  },
                ),
    );
  }
}
