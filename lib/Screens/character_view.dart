import 'package:flutter/material.dart';
import '../Models/character.dart';

class CharacterSheetPage extends StatelessWidget {
  final Character character;

  const CharacterSheetPage({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text(character.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildAbilityScores(),
            const SizedBox(height: 20),
            _buildProficiencies(),
            const SizedBox(height: 20),
            _buildSkills(),
            const SizedBox(height: 20),
            _buildFeatures(),
            const SizedBox(height: 20),
            _buildLanguages(),
            const SizedBox(height: 20),
            _buildBackground(),
          ])
      ));
  }

  Widget _buildHeader() {
  return Column(
    children: [
      Text(character.name, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
      Text('${character.race.name} - ${character.characterClass.name} - ${character.background.name}', style: const TextStyle( fontSize: 18)),
    ],);
  }

  Widget _buildAbilityScores(){
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _statCard('STR', character.strength),
        _statCard('DEX', character.dexterity),
        _statCard('CON', character.constitution),
        _statCard('INT', character.intelligence),
        _statCard('WIS', character.wisdom),
        _statCard('CHA', character.charisma),
      ]);
  }

  Widget _statCard( String label, int score) {
    return SizedBox(
      width: 100,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text( label, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(score.toString(), style: const TextStyle(fontSize: 24)),
              Text(_modifier(score))
            ]
          )),));
  }

  String _modifier(int score) {
    final mod = ((score - 10) / 2).floor();
    return mod >= 0 ? '+$mod' : '$mod';
  }

  Widget _buildProficiencies() {
    return _section( 'Proficiencies', character.characterClass.proficiencies.map((p) => p.name).toList());
  }

  Widget _buildSkills() {
    return Card( child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Skills', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Divider(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: character.skills.map((skill){
              final mod = character.getAbilityModifier(skill.abilityScore);
              return Chip(avatar: CircleAvatar( child: Text( mod >= 0 ? '+$mod' : '$mod')), label: Text('${skill.name} (${skill.abilityScore})'));
            }).toList())
        ]
        )),);
  }

  Widget _buildFeatures() {
    final features = [...character.race.traits.map((t) => t.name), ...character.characterClass.features.map((f) => f.name)];

    return _section('Features & Traits', features);
  }

  Widget _buildLanguages() {
    return _section( 'Languages', character.race.languages.map((l) => l.name).toList());
  }

  Widget _buildBackground() {
    final background = character.background;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text ( 'Background', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text( 'Feature: ${background.featureName}'),
            const SizedBox(height: 8),
            if (background.personalityTraits.isNotEmpty)
              Text('Personality: ${background.personalityTraits.first}'),
            if (background.ideals.isNotEmpty)
              Text('Ideal: ${background.ideals.first}'),
            if (background.bonds.isNotEmpty)
              Text('Bond: ${background.bonds.first}'),
            if (background.flaws.isNotEmpty)
              Text('Flaw: ${background.flaws.first}'),
          ])),);
  }

  Widget _section( String title, List<String> values) {
    return Card( child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text( title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Divider(),
          ...values.map((v) => Padding( padding: const EdgeInsets.symmetric(vertical: 2), child: Text(v)))
        ])));
  }
}

