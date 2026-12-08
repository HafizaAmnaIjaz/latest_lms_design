import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';

class _FlashCardItem {
  const _FlashCardItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.example,
  });

  final String id;
  final String question;
  final String answer;
  final String example;
}

class _FlashDeck {
  const _FlashDeck({
    required this.id,
    required this.course,
    required this.module,
    required this.description,
    required this.cards,
  });

  final String id;
  final String course;
  final String module;
  final String description;
  final List<_FlashCardItem> cards;
}

/// Flutter widget version of `app/screens/student-flashcards.html`.
class StudentFlashcardsScreen extends StatefulWidget {
  const StudentFlashcardsScreen({super.key});

  @override
  State<StudentFlashcardsScreen> createState() =>
      _StudentFlashcardsScreenState();
}

class _StudentFlashcardsScreenState extends State<StudentFlashcardsScreen> {
  static const List<_FlashDeck> _decks = [
    _FlashDeck(
      id: 'ielts-reading',
      course: 'IELTS',
      module: 'Reading',
      description: 'Build confidence with essential reading strategies.',
      cards: [
        _FlashCardItem(
          id: 'rd-1',
          question: 'What is skimming?',
          answer: 'Reading quickly to understand the main idea of a text.',
          example:
              'Look at headings, topic sentences and repeated ideas before reading in detail.',
        ),
        _FlashCardItem(
          id: 'rd-2',
          question: 'What is scanning?',
          answer:
              'Looking quickly through a text to find a specific piece of information.',
          example:
              'Find a date, name, number or keyword without reading every sentence.',
        ),
        _FlashCardItem(
          id: 'rd-3',
          question: 'What does “coherent” mean?',
          answer: 'Clear, logical and easy to understand.',
          example:
              'A coherent paragraph connects its ideas in a sensible order.',
        ),
        _FlashCardItem(
          id: 'rd-4',
          question: 'What is an inference?',
          answer:
              'A conclusion drawn from clues in the text and what you already know.',
          example:
              'Use evidence from the passage rather than adding an unsupported assumption.',
        ),
      ],
    ),
    _FlashDeck(
      id: 'ielts-listening',
      course: 'IELTS',
      module: 'Listening',
      description:
          'Practise listening strategies and recognise key information.',
      cards: [
        _FlashCardItem(
          id: 'li-1',
          question: 'Why should you read the questions before listening?',
          answer:
              'To predict the information you need and know what to listen for.',
          example:
              'Check whether an answer is likely to be a name, date, place or number.',
        ),
        _FlashCardItem(
          id: 'li-2',
          question: 'What is a distractor?',
          answer:
              'Information that seems like the answer but is corrected or replaced later.',
          example:
              '“We’ll meet on Tuesday—actually, Wednesday works better.”',
        ),
        _FlashCardItem(
          id: 'li-3',
          question: 'Why do word limits matter?',
          answer:
              'Answers that exceed the permitted word limit may be marked incorrect.',
          example: 'For “NO MORE THAN TWO WORDS”, do not write three words.',
        ),
      ],
    ),
    _FlashDeck(
      id: 'web-html',
      course: 'Web Development',
      module: 'HTML fundamentals',
      description: 'Review the building blocks of an accessible web page.',
      cards: [
        _FlashCardItem(
          id: 'ht-1',
          question: 'What is semantic HTML?',
          answer:
              'HTML elements that describe the meaning and purpose of their content.',
          example:
              'Use <nav> for navigation and <main> for the page’s main content.',
        ),
        _FlashCardItem(
          id: 'ht-2',
          question: 'What is the purpose of an alt attribute?',
          answer: 'To provide a text alternative for an image.',
          example:
              'Describe meaningful information; use empty alt text for decorative images.',
        ),
        _FlashCardItem(
          id: 'ht-3',
          question: 'How is a button different from a link?',
          answer:
              'A button performs an action. A link navigates to another location.',
          example:
              'Use a button to submit a form and a link to open a different page.',
        ),
      ],
    ),
  ];

  int _deckIndex = 0;
  String _filter = 'all'; // all, learned, unlearned
  int _cardIndex = 0;
  bool _flipped = false;
  late List<String> _order;
  final Map<String, Set<String>> _learnedByDeck = {};

  @override
  void initState() {
    super.initState();
    _order = _decks[0].cards.map((c) => c.id).toList();
  }

  _FlashDeck get _deck => _decks[_deckIndex];
  Set<String> get _learned => _learnedByDeck.putIfAbsent(_deck.id, () => {});

  List<_FlashCardItem> get _visibleCards {
    final map = {for (final c in _deck.cards) c.id: c};
    return _order
        .map((id) => map[id])
        .whereType<_FlashCardItem>()
        .where((c) {
      if (_filter == 'learned') return _learned.contains(c.id);
      if (_filter == 'unlearned') return !_learned.contains(c.id);
      return true;
    }).toList(growable: false);
  }

  void _selectDeck(int idx) {
    setState(() {
      _deckIndex = idx;
      _order = _decks[idx].cards.map((c) => c.id).toList();
      _filter = 'all';
      _cardIndex = 0;
      _flipped = false;
    });
  }

  void _shuffle() {
    final rnd = math.Random();
    setState(() {
      _order.shuffle(rnd);
      _cardIndex = 0;
      _flipped = false;
    });
  }

  void _toggleLearned(_FlashCardItem card) {
    setState(() {
      if (_learned.contains(card.id)) {
        _learned.remove(card.id);
      } else {
        _learned.add(card.id);
      }
      if (_filter != 'all') {
        _flipped = false;
        final len = _visibleCards.length;
        if (_cardIndex >= len) _cardIndex = math.max(0, len - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final cards = _visibleCards;
    final safeIndex =
        cards.isEmpty ? 0 : _cardIndex.clamp(0, cards.length - 1);
    final currentCard = cards.isEmpty ? null : cards[safeIndex];
    final learnedCount = _learned.length;
    final totalCount = _deck.cards.length;
    final pct = totalCount == 0 ? 0 : ((learnedCount / totalCount) * 100).round();

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Flashcards', showBack: true),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Text(
              'Flashcards',
              style: p.style(26, w: FontWeight.w700, spacing: -0.6),
            ),
            const SizedBox(height: 4),
            Text(
              'A little practice. A stronger memory.',
              style: p.style(13.5, color: p.muted),
            ),
            const SizedBox(height: 16),

            // Horizontal deck selector
            SizedBox(
              height: 106,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _decks.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, i) {
                  final d = _decks[i];
                  final selected = i == _deckIndex;
                  final deckLearned = (_learnedByDeck[d.id] ?? {}).length;
                  return SizedBox(
                    width: 196,
                    child: Material(
                      color: selected ? p.primarySoft : p.surface,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        onTap: () => _selectDeck(i),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: selected ? p.primary : p.border,
                              width: selected ? 1.6 : 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                d.course.toUpperCase(),
                                style: p.style(
                                  10,
                                  w: FontWeight.w700,
                                  color: p.primary,
                                  spacing: 0.8,
                                ),
                              ),
                              Text(
                                d.module,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: p.style(14.5, w: FontWeight.w700),
                              ),
                              Text(
                                '$deckLearned / ${d.cards.length} learned',
                                style: p.style(11.5, color: p.muted),
                              ),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: deckLearned / d.cards.length,
                                  minHeight: 5,
                                  backgroundColor: p.chip,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    p.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Progress & filters panel
            Container(
              padding: const EdgeInsets.all(16),
              decoration: p.card(radius: 18, shadow: false),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_deck.course} · ${_deck.module}',
                              style: p.style(16, w: FontWeight.w700),
                            ),
                            Text(
                              _deck.description,
                              style: p.style(12, color: p.muted),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Shuffle cards',
                        onPressed: cards.length > 1 ? _shuffle : null,
                        icon: Icon(Icons.shuffle_rounded, color: p.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _FilterPill(
                        label: 'All ($totalCount)',
                        selected: _filter == 'all',
                        onTap: () => setState(() {
                          _filter = 'all';
                          _cardIndex = 0;
                          _flipped = false;
                        }),
                      ),
                      _FilterPill(
                        label: 'Learned ($learnedCount)',
                        selected: _filter == 'learned',
                        onTap: () => setState(() {
                          _filter = 'learned';
                          _cardIndex = 0;
                          _flipped = false;
                        }),
                      ),
                      _FilterPill(
                        label: 'Not learned (${totalCount - learnedCount})',
                        selected: _filter == 'unlearned',
                        onTap: () => setState(() {
                          _filter = 'unlearned';
                          _cardIndex = 0;
                          _flipped = false;
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$learnedCount of $totalCount cards learned',
                        style: p.style(12, color: p.muted),
                      ),
                      Text(
                        '$pct%',
                        style: p.style(12.5, w: FontWeight.w700, color: p.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: totalCount == 0 ? 0 : learnedCount / totalCount,
                      minHeight: 7,
                      backgroundColor: p.chip,
                      valueColor: AlwaysStoppedAnimation<Color>(p.primary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Study Card Stage
            if (currentCard == null)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: p.card(radius: 22, shadow: true),
                child: Column(
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 38,
                      color: StatusColors.success,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _filter == 'unlearned'
                          ? 'You’ve learned this deck!'
                          : 'No learned cards yet.',
                      style: p.style(17, w: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _filter == 'unlearned'
                          ? 'Review all cards again to keep your recall strong.'
                          : 'Reveal a card and mark it learned when you feel confident.',
                      textAlign: TextAlign.center,
                      style: p.style(13, color: p.muted),
                    ),
                    const SizedBox(height: 14),
                    BrandSecondaryButton(
                      label: 'Show all cards',
                      onPressed: () => setState(() {
                        _filter = 'all';
                        _cardIndex = 0;
                        _flipped = false;
                      }),
                    ),
                  ],
                ),
              )
            else ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Card ${safeIndex + 1} of ${cards.length}',
                    style: p.style(12.5, w: FontWeight.w600, color: p.muted),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: (_learned.contains(currentCard.id)
                              ? StatusColors.success
                              : p.muted)
                          .withAlpha(28),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _learned.contains(currentCard.id)
                          ? '✓ Learned'
                          : 'Not learned',
                      style: p.style(
                        11.5,
                        w: FontWeight.w700,
                        color: _learned.contains(currentCard.id)
                            ? StatusColors.success
                            : p.muted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => setState(() => _flipped = !_flipped),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: double.infinity,
                  constraints: const BoxConstraints(minHeight: 220),
                  padding: const EdgeInsets.all(22),
                  decoration: _flipped
                      ? BoxDecoration(
                          gradient: p.gradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: p.softShadow,
                        )
                      : p.card(radius: 24, shadow: true),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _flipped ? 'THE ANSWER' : 'QUICK RECALL',
                        style: p.style(
                          10.5,
                          w: FontWeight.w700,
                          color: _flipped
                              ? p.onPrimary.withAlpha(210)
                              : p.primary,
                          spacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _flipped ? currentCard.answer : currentCard.question,
                        style: p.style(
                          20,
                          w: FontWeight.w700,
                          color: _flipped ? p.onPrimary : p.text,
                          height: 1.35,
                        ),
                      ),
                      if (_flipped) ...[
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: p.onPrimary.withAlpha(28),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'IN PRACTICE',
                                style: p.style(
                                  9.5,
                                  w: FontWeight.w700,
                                  color: p.onPrimary.withAlpha(200),
                                  spacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                currentCard.example,
                                style: p.style(
                                  12.5,
                                  color: p.onPrimary,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(
                            Icons.refresh_rounded,
                            size: 16,
                            color: _flipped
                                ? p.onPrimary.withAlpha(210)
                                : p.muted,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _flipped
                                ? 'Tap to show question'
                                : 'Tap to reveal answer',
                            style: p.style(
                              12,
                              color: _flipped
                                  ? p.onPrimary.withAlpha(210)
                                  : p.muted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: BrandSecondaryButton(
                      label: '← Prev',
                      onPressed: safeIndex == 0
                          ? null
                          : () => setState(() {
                                _cardIndex = safeIndex - 1;
                                _flipped = false;
                              }),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: BrandSecondaryButton(
                      label: 'Next →',
                      onPressed: safeIndex >= cards.length - 1
                          ? null
                          : () => setState(() {
                                _cardIndex = safeIndex + 1;
                                _flipped = false;
                              }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              BrandPrimaryButton(
                label: _learned.contains(currentCard.id)
                    ? 'Mark as not learned'
                    : '✓ Mark as learned',
                onPressed: () => _toggleLearned(currentCard),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
      backgroundColor: p.bg,
      selectedColor: p.primarySoft,
      side: BorderSide(color: selected ? p.primary : p.border),
      labelStyle: p.style(
        12,
        w: selected ? FontWeight.w700 : FontWeight.w500,
        color: selected ? p.primary : p.muted,
      ),
    );
  }
}
