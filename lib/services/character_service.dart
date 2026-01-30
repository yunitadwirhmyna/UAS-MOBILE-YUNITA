import 'package:pertemuan_12/models/character.dart';

class CharacterService {
  Future<List<Character>> getCharacter() async {
    // Simulasi delay seperti API
    await Future.delayed(const Duration(seconds: 1));
    return _getMockCharacters();
  }

  Future<Character> getCharacterById(String id) async {
    final characters = _getMockCharacters();
    return characters.firstWhere(
      (character) => character.id == id,
      orElse: () => characters.first,
    );
  }

  // =========================
  // MOCK DATA TENKI NO KO
  // =========================
  List<Character> _getMockCharacters() {
    return [
      Character(
        id: "1",
        name: "Hodaka Morishima",
        role: "Main Character",
        description:
            "Seorang remaja yang kabur ke Tokyo dan bertemu Hina, gadis dengan kemampuan mengendalikan cuaca.",
        photoUrl:
            "https://upload.wikimedia.org/wikipedia/commons/7/7b/Hodaka_Morishima_Tenki_no_Ko.png",
        affiliation: "Protagonist",
        firstAppearance: "Tenki no Ko (2019)",
        voicedBy: "Kotaro Daigo",
      ),
      Character(
        id: "2",
        name: "Hina Amano",
        role: "Female Lead",
        description:
            "Gadis ceria yang memiliki kekuatan untuk menghentikan hujan dan menghadirkan sinar matahari.",
        photoUrl:
            "https://upload.wikimedia.org/wikipedia/commons/3/3c/Hina_Amano_Tenki_no_Ko.png",
        affiliation: "Protagonist",
        firstAppearance: "Tenki no Ko (2019)",
        voicedBy: "Nana Mori",
      ),
      Character(
        id: "3",
        name: "Keisuke Suga",
        role: "Supporting Character",
        description:
            "Seorang penulis majalah misterius yang membantu Hodaka bertahan hidup di Tokyo.",
        photoUrl:
            "https://upload.wikimedia.org/wikipedia/commons/6/6a/Keisuke_Suga_Tenki_no_Ko.png",
        affiliation: "Supporting",
        firstAppearance: "Tenki no Ko (2019)",
        voicedBy: "Shun Oguri",
      ),
      Character(
        id: "4",
        name: "Natsumi Suga",
        role: "Supporting Character",
        description:
            "Keponakan Keisuke yang energik dan penuh semangat.",
        photoUrl:
            "https://upload.wikimedia.org/wikipedia/commons/4/49/Natsumi_Suga_Tenki_no_Ko.png",
        affiliation: "Supporting",
        firstAppearance: "Tenki no Ko (2019)",
        voicedBy: "Tsubasa Honda",
      ),
    ];
  }
}
