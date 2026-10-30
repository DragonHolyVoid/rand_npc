import 'package:flutter/material.dart';
import 'package:rand_npc/features/campaigns/data/repositories/campaign_repository_impl.dart';
import 'package:rand_npc/features/characters/data/repositories/character_repositories_impl.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/services/character_progression_service.dart';
import '../../../../core/services/skill_service.dart';
import '../../../../core/services/saving_throw_service.dart';
import '../../../../core/services/passive_score_service.dart';
import '../../../../core/services/spell_slot_service.dart';

import '../widgets/add_note_dialog.dart';
import '../../domain/character_note.dart';

import '../../../campaigns/domain/entities/campaign.dart'
    as campaign_domain;
import '../../../campaigns/presentation/widgets/select_campaign_dialog.dart';

import '../../domain/character.dart'
    as domain;

class CharacterSheet extends StatefulWidget {
  final domain.Character character;

  const CharacterSheet({ super.key, required this.character });

  @override
  State<CharacterSheet> createState() => _CharacterSheetState();
}

class _CharacterSheetState extends State<CharacterSheet> {

  late final CharacterRepositoryImpl characterRepository;

  late final CampaignRepositoryImpl campaignRepository;

  late final CharacterProgressionService progressionService;

  late domain.Character character;

  @override
  void initState() {
    super.initState();

    character = widget.character;

    final database = AppDatabase();

    characterRepository = CharacterRepositoryImpl( database,);

    campaignRepository = CampaignRepositoryImpl( database,);

    progressionService = CharacterProgressionService();
  }

  int get proficiencyBonus {
    final level = character.level;

    if (level <= 4) return 2;
    if (level <= 8) return 3;
    if (level <= 12) return 4;
    if (level <= 16) return 5;

    return 6;
  }

  Future<void> assignToCampaign() async {
    final campaigns = await campaignRepository.getCampaigns();

    if (!mounted) return;

    final selected = await showDialog<campaign_domain.Campaign>(
      context: context,
      builder: (_) => SelectCampaignDialog( campaigns: campaigns )
    );

    if (selected == null) return;
  }

  int calculateHpGain() { return 5;}

  Future<void> levelUpCharacter() async {

    final updated = progressionService.levelUp(character);
    final gainedAsi = progressionService.grantsAsi(updated.level);

    await characterRepository.updateCharacter(updated);

    if (!mounted) return;

    setState(() { character = updated;});

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text( gainedAsi
          ? '${updated.name} reached level '
            '${updated.level} and gained '
            'an Ability Score Improvement! '
          : '${updated.name} reached level '
            '${updated.level}'
    )));

  }

  int get initiative => character .abilities .dexterityModifier;

  int get armorClass => 10 + character.abilities.dexterityModifier;

  @override
  Widget build( BuildContext context ) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBanner(context),

            _buildCharacterHeader(),

            _buildCombatStats(),

            _buildAbilityScores(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSkills(),

                    const SizedBox(height: 16),

                    _buildSavingThrows(),

                    const SizedBox(height: 16),

                    _buildPassiveScores(),

                    const SizedBox(height: 16),

                    _buildFeatures(),

                    const SizedBox( height: 16 ),

                    _buildFeats(),

                    const SizedBox(height: 16),

                    _buildInventory(),

                    const SizedBox( height: 16 ),

                    _buildSpellSlots(),

                    _buildSpells(),

                    const SizedBox( height: 16 ),

                    _buildNotes(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBanner( BuildContext context ) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric( horizontal: 8 ),
      child: Row(
        children: [ IconButton(
            onPressed: () { Navigator.pop(context); },
            icon: const Icon( Icons.home ),
          ),

          Expanded(
            child: Center(
              child: Text( character.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              // Future Profile Screen
            },
            icon: const Icon( Icons.person ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterHeader() {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text( character.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox( height: 8 ),

            Text( '${character.race} • ' '${character.characterClass}' ),

            Text( 'Level ${character.level}' ),

            if (character.subclass != null)
              Text('Subclass: ${character.subclass}'),

            if (character.campaignId != null)
              Text( 'Campaign Assigned',),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: assignToCampaign,
              child: const Text( 'Assign To Campaign',)
            ),

            const SizedBox( height: 12),

            ElevatedButton(
              onPressed: levelUpCharacter,
              child: const Text( 'Level Up')),
          ],
        ),
      ),
    );
  }

  Widget _buildCombatStats() {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _statTile( 'HP', '${character.currentHp}' ),
            _statTile( 'AC', '$armorClass' ),
            _statTile( 'INIT', initiative >= 0 ? '+$initiative' : '$initiative' ),
            _statTile( 'PROF', '+$proficiencyBonus' ),
          ],
        ),
      ),
    );
  }

  Widget _statTile(
    String label,
    String value,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label),
      ],
    );
  }

  Widget _buildAbilityScores() {
  return SizedBox(
    height: 140,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _abilityCard( 'STR', character.abilities.strength, character.abilities.strengthModifier ),

          _abilityCard( 'DEX', character.abilities.dexterity, character.abilities.dexterityModifier ),

          _abilityCard( 'CON', character.abilities.constitution, character.abilities.constitutionModifier ),

          _abilityCard( 'INT', character.abilities.intelligence, character.abilities.intelligenceModifier ),

          _abilityCard( 'WIS', character.abilities.wisdom, character.abilities.wisdomModifier ),

          _abilityCard( 'CHA', character.abilities.charisma, character.abilities.charismaModifier, ),
        ],
      ),
    ),
  );
  }

  Widget _buildFeatures() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [ const Text( 'Features',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox( height: 12 ),

            if (character.features.isEmpty)
              const Text( 'No Features Yet' ),

            const Text('Class Features'),

            ...character.features.map((feature) => Card(
              child: ListTile(
                title: Text(feature.name),
                subtitle: Text(feature.description))))
          ],
        ),
      ),
    );
  }

  Widget _buildFeats() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            const Text('Feats',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            )),

            const SizedBox(height: 12),

            if (character.feats.isEmpty) const Text('No Feats'),

            ...character.feats.map((feat) => ListTile(
              title: Text(feat.name),
              subtitle: Text(feat.description)))
          ]
        )
      )
    );
  }

  Widget _buildInventory() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [ const Text( 'Inventory',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox( height: 12 ),

          if (character.inventory.isEmpty)
            const Text( 'No Items' ),

          ...character.inventory.map( (item) => ListTile(
              title: Text( item.itemName ),
              subtitle: Text( item.description ),
              trailing: Text( 'x${item.quantity}' ),
            ),
          ),
        ],
      ),
    ),
  );
  }

  Widget _buildSpells() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [ Text( 'Spells',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            if (character.spells.isEmpty)
              const Text( 'No Spells' ),

            ...character.spells.map((spell) => Card(
              child: ListTile(
                title: Text(spell.spellName),
                subtitle: Text('Level ' '${spell.spellLevel}'),
                trailing: spell.prepared ? const Icon( Icons.check) : null),)),
          ],
        ),
      ),
    );
  }

  Widget _buildSpellSlots() {
    final slots = SpellSlotService().slotsForLevel(character.characterClass, character.level);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Spell Slots',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 12),

            Text('Level 1: ${slots.firstLevel}'),
            Text('Level 2: ${slots.secondLevel}'),
            Text('Level 3: ${slots.thirdLevel}'),
            Text('Level 4: ${slots.fourthLevel}'),
            Text('Level 5: ${slots.fifthLevel}'),
            Text('Level 6: ${slots.sixthLevel}'),
            Text('Level 7: ${slots.seventhLevel}'),
            Text('Level 8: ${slots.eighthLevel}'),
            Text('Level 9: ${slots.ninthLevel}'),
          ])),);
  }

  Widget _buildSkills() {
    final skills = SkillService().generateSkills(character.characterClass,character.abilities, proficiencyBonus);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Skills',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              )
            ),

            const SizedBox(height: 16),

            ...skills.map((skill) => ListTile(
              dense: true,
              title: Row(
                children: [
                  Text(skill.name),
                  if (skill.proficient) const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Icon(Icons.star, size: 16)
                  ),
                ]
              ),
              subtitle: Text(skill.governingAbility),
              trailing: Text(skill.modifier >= 0 ? '+${skill.modifier}' : '${skill.modifier}')
            ))
          ]
        )
      )
    );
  }

  Widget _buildSavingThrows() {
    final savingThrows = SavingThrowService().generateSavingThrows(
      character.characterClass, character.abilities, proficiencyBonus
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Saving Throws',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              )),
            
            const SizedBox(height: 16),

            ...savingThrows.map((save) => ListTile(
              dense: true,
              leading: save.proficient ? const Icon(Icons.star, size: 18) : null,
              title: Text(save.ability),
              trailing: Text(save.modifier >= 0 ? '+${save.modifier}' : '${save.modifier}')
            )),
          ]
        )
      )
    );
  }

  Widget _buildPassiveScores() {
    final passive = PassiveScoreService().generatePassiveScores(
      abilities: character.abilities, proficiencyBonus: proficiencyBonus, characterClass: character.characterClass
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text( 'Passive Scores',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
            ),
            
            const SizedBox(height: 12),

            ListTile(
              dense: true,
              title: const Text('Passive Perception'),
              trailing: Text('${passive.perception}')
            ),

            ListTile(
              dense: true,
              title: const Text('Passive Investigation'),
              trailing: Text('${passive.investigation}')
            ),

            ListTile(
              dense: true,
              title: const Text('Passive Insight'),
              trailing: Text('${passive.insight}')
            ),
          ]
        )
      )
    );
  }

  Widget _buildNotes() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [ Row(
            children: [ const Text( 'Notes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

              const Spacer(),

              IconButton(
                onPressed: addNote,
                icon: const Icon( Icons.add ),
              ),
            ],
          ),

          const SizedBox( height: 12 ),

          if (character.notes.isEmpty) const Text( 'No Notes'),

          ...character.notes.map((note) => Card(
            child: ListTile(
              title: Text(note.title),
              subtitle: Text(note.content),
            ),)),
          ],
        ),
      ),
    );
  }

  Future<void> addNote() async {

    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const AddNoteDialog(),
    );

    if (result == null) return;

    final note = CharacterNote(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: result['title'] ?? '',
      content: result['content'] ?? '',
      createdAt: DateTime.now(),);

    await characterRepository.saveNote(character.id, note);

    setState(() {
      character = character.copyWith(notes: [...character.notes, note]);
    });

  }

  Widget _abilityCard(
    String label,
    int score,
    int modifier,
    ) {
    
    final modifierText = modifier >= 0 ? '+$modifier' : '$modifier';

    return Container(
      width: 100,
      margin: const EdgeInsets.only(
        right: 12,
      ),
      child: Card(
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

              const SizedBox( height: 12 ),

              Text(
                score.toString(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox( height: 8 ),

              Text( modifierText,
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}