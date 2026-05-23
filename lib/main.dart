import 'package:flutter/material.dart';
import 'word_list.dart';

void main() {
  runApp(const DictionaryApp());
}

class DictionaryApp extends StatefulWidget {
  const DictionaryApp({super.key});

  @override
  State<DictionaryApp> createState() => _DictionaryAppState();
}

class _DictionaryAppState extends State<DictionaryApp> {
  static const Color _pinkColor = Color(0xFFFFB6C1);
  static const Color _darkPinkColor = Color(0xFFFF69B4);
  static const Color _whiteColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GenZ Slang Dictionary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _darkPinkColor,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: _pinkColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: _darkPinkColor,
          foregroundColor: _whiteColor,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: _whiteColor.withAlpha(230),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          displayMedium: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          displaySmall: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          headlineLarge: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          headlineSmall: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          titleMedium: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          titleSmall: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(fontFamily: 'QilkaBold', color: _whiteColor),
          bodyMedium: TextStyle(fontFamily: 'QilkaBold', color: _whiteColor),
          bodySmall: TextStyle(fontFamily: 'QilkaBold', color: _whiteColor),
          labelLarge: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          labelMedium: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
          labelSmall: TextStyle(
            fontFamily: 'QilkaBold',
            color: _whiteColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: _whiteColor.withAlpha(230),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          hintStyle: TextStyle(
            fontFamily: 'QilkaBold',
            color: Colors.grey[400],
          ),
        ),
      ),
      home: const DictionaryPage(),
    );
  }
}

class DictionaryPage extends StatefulWidget {
  const DictionaryPage({super.key});

  @override
  State<DictionaryPage> createState() => _DictionaryPageState();
}

class _DictionaryPageState extends State<DictionaryPage> {
  static const List<String> _alphabet = [
    'All',
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
  ];

  final TextEditingController _searchController = TextEditingController();
  final List<DictionaryEntry> _dictionary = getWordList();
  List<DictionaryEntry> _filteredWords = [];
  DictionaryEntry? _selectedWord;
  String _selectedLetter = 'All';

  @override
  void initState() {
    super.initState();
    _filteredWords = _dictionary;
  }

  static List<DictionaryEntry> _buildDictionary() {
    final entries = <DictionaryEntry>[
      DictionaryEntry(
        word: 'abandon',
        partOfSpeech: 'verb',
        definition: 'To leave or give up completely.',
        example: 'They had to abandon the plan due to bad weather.',
      ),
      DictionaryEntry(
        word: 'ability',
        partOfSpeech: 'noun',
        definition: 'The quality of being able to do something.',
        example: 'She has the ability to speak three languages.',
      ),
      DictionaryEntry(
        word: 'able',
        partOfSpeech: 'adjective',
        definition: 'Having the power or skill to do something.',
        example: 'He is able to solve complex problems.',
      ),
      DictionaryEntry(
        word: 'about',
        partOfSpeech: 'preposition',
        definition: 'Concerning or relating to.',
        example: 'We talked about the new project.',
      ),
      DictionaryEntry(
        word: 'above',
        partOfSpeech: 'preposition',
        definition: 'In or to a higher place.',
        example: 'The bird flew above the trees.',
      ),
      DictionaryEntry(
        word: 'accept',
        partOfSpeech: 'verb',
        definition: 'To agree to or receive willingly.',
        example: 'She accepted the job offer.',
      ),
      DictionaryEntry(
        word: 'accident',
        partOfSpeech: 'noun',
        definition: 'An unexpected event causing harm or damage.',
        example: 'The car accident injured no one.',
      ),
      DictionaryEntry(
        word: 'account',
        partOfSpeech: 'noun',
        definition: 'A report or description of events.',
        example: 'Please give an account of what happened.',
      ),
      DictionaryEntry(
        word: 'achieve',
        partOfSpeech: 'verb',
        definition: 'To succeed in doing or gaining something.',
        example: 'She achieved her goal of running a marathon.',
      ),
      DictionaryEntry(
        word: 'across',
        partOfSpeech: 'preposition',
        definition: 'From one side to the other.',
        example: 'Walk across the bridge to reach the other side.',
      ),
      DictionaryEntry(
        word: 'act',
        partOfSpeech: 'verb',
        definition: 'To do something; to take action.',
        example: 'We must act quickly to solve this problem.',
      ),
      DictionaryEntry(
        word: 'active',
        partOfSpeech: 'adjective',
        definition: 'Engaged in action; energetic.',
        example: 'She leads an active lifestyle.',
      ),
      DictionaryEntry(
        word: 'activity',
        partOfSpeech: 'noun',
        definition: 'A thing that a person does.',
        example: 'Swimming is her favorite activity.',
      ),
      DictionaryEntry(
        word: 'actor',
        partOfSpeech: 'noun',
        definition: 'A person who performs in a play or movie.',
        example: 'The actor gave a brilliant performance.',
      ),
      DictionaryEntry(
        word: 'actual',
        partOfSpeech: 'adjective',
        definition: 'Existing in fact; real.',
        example: 'The actual cost was higher than expected.',
      ),
      DictionaryEntry(
        word: 'add',
        partOfSpeech: 'verb',
        definition: 'To join something to something else.',
        example: 'Add sugar to the mixture.',
      ),
      DictionaryEntry(
        word: 'address',
        partOfSpeech: 'noun',
        definition: 'The place where a person lives or works.',
        example: 'Please write your address on the form.',
      ),
      DictionaryEntry(
        word: 'admire',
        partOfSpeech: 'verb',
        definition: 'To regard with respect and approval.',
        example: 'I admire your courage.',
      ),
      DictionaryEntry(
        word: 'admit',
        partOfSpeech: 'verb',
        definition: 'To confess or acknowledge.',
        example: 'He admitted his mistake.',
      ),
      DictionaryEntry(
        word: 'adult',
        partOfSpeech: 'noun',
        definition: 'A person who has grown to full size.',
        example: 'The movie is for adults only.',
      ),
      DictionaryEntry(
        word: 'advance',
        partOfSpeech: 'verb',
        definition: 'To move forward or make progress.',
        example: 'Technology continues to advance rapidly.',
      ),
      DictionaryEntry(
        word: 'advice',
        partOfSpeech: 'noun',
        definition: 'A recommendation about what to do.',
        example: 'Can you give me some advice?',
      ),
      DictionaryEntry(
        word: 'advise',
        partOfSpeech: 'verb',
        definition: 'To give advice or recommendations.',
        example: 'I would advise you to wait.',
      ),
      DictionaryEntry(
        word: 'affair',
        partOfSpeech: 'noun',
        definition: 'An event or set of related events.',
        example: 'The wedding was a grand affair.',
      ),
      DictionaryEntry(
        word: 'affect',
        partOfSpeech: 'verb',
        definition: 'To cause a change in; to influence.',
        example: 'The weather will affect our plans.',
      ),
      DictionaryEntry(
        word: 'afford',
        partOfSpeech: 'verb',
        definition: 'To have enough money for something.',
        example: 'I cannot afford a new car.',
      ),
      DictionaryEntry(
        word: 'afraid',
        partOfSpeech: 'adjective',
        definition: 'Feeling fear; frightened.',
        example: 'She is afraid of heights.',
      ),
      DictionaryEntry(
        word: 'after',
        partOfSpeech: 'preposition',
        definition: 'Later than; following.',
        example: 'We went home after the movie.',
      ),
      DictionaryEntry(
        word: 'afternoon',
        partOfSpeech: 'noun',
        definition: 'The time from noon to evening.',
        example: 'Let us meet this afternoon.',
      ),
      DictionaryEntry(
        word: 'again',
        partOfSpeech: 'adverb',
        definition: 'Once more; another time.',
        example: 'Please try again.',
      ),
      DictionaryEntry(
        word: 'against',
        partOfSpeech: 'preposition',
        definition: 'In opposition to; contrary to.',
        example: 'He leaned against the wall.',
      ),
      DictionaryEntry(
        word: 'age',
        partOfSpeech: 'noun',
        definition: 'The number of years a person has lived.',
        example: 'What is your age?',
      ),
      DictionaryEntry(
        word: 'agency',
        partOfSpeech: 'noun',
        definition: 'An organization that provides a service.',
        example: 'She works for a travel agency.',
      ),
      DictionaryEntry(
        word: 'agent',
        partOfSpeech: 'noun',
        definition: 'A person who acts on behalf of another.',
        example: 'The insurance agent helped us.',
      ),
      DictionaryEntry(
        word: 'agree',
        partOfSpeech: 'verb',
        definition: 'To have the same opinion.',
        example: 'I agree with what you said.',
      ),
      DictionaryEntry(
        word: 'agreement',
        partOfSpeech: 'noun',
        definition: 'A mutual arrangement between parties.',
        example: 'We reached an agreement on the price.',
      ),
      DictionaryEntry(
        word: 'ahead',
        partOfSpeech: 'adverb',
        definition: 'In front; before.',
        example: 'Go straight ahead.',
      ),
      DictionaryEntry(
        word: 'aid',
        partOfSpeech: 'verb',
        definition: 'To help or assist.',
        example: 'They aided the victims of the disaster.',
      ),
      DictionaryEntry(
        word: 'aim',
        partOfSpeech: 'verb',
        definition: 'To point or direct at a target.',
        example: 'He aimed the gun at the target.',
      ),
      DictionaryEntry(
        word: 'air',
        partOfSpeech: 'noun',
        definition: 'The invisible gas surrounding the earth.',
        example: 'The air was fresh and clean.',
      ),
      DictionaryEntry(
        word: 'airplane',
        partOfSpeech: 'noun',
        definition: 'A powered aircraft with wings.',
        example: 'We flew by airplane to Paris.',
      ),
      DictionaryEntry(
        word: 'airport',
        partOfSpeech: 'noun',
        definition: 'A place where aircraft take off and land.',
        example: 'We arrived at the airport early.',
      ),
      DictionaryEntry(
        word: 'alarm',
        partOfSpeech: 'noun',
        definition: 'A device that warns of danger.',
        example: 'The alarm woke everyone up.',
      ),
      DictionaryEntry(
        word: 'album',
        partOfSpeech: 'noun',
        definition: 'A collection of recordings or photographs.',
        example: 'She released a new album.',
      ),
      DictionaryEntry(
        word: 'alive',
        partOfSpeech: 'adjective',
        definition: 'Having life; living.',
        example: 'Is the patient still alive?',
      ),
      DictionaryEntry(
        word: 'allow',
        partOfSpeech: 'verb',
        definition: 'To give permission.',
        example: 'The rules do not allow smoking here.',
      ),
      DictionaryEntry(
        word: 'almost',
        partOfSpeech: 'adverb',
        definition: 'Very close to but not completely.',
        example: 'It is almost time to leave.',
      ),
      DictionaryEntry(
        word: 'alone',
        partOfSpeech: 'adjective',
        definition: 'Without others; by oneself.',
        example: 'She lives alone in the city.',
      ),
      DictionaryEntry(
        word: 'along',
        partOfSpeech: 'preposition',
        definition: 'From one end to the other.',
        example: 'Walk along this road.',
      ),
      DictionaryEntry(
        word: 'already',
        partOfSpeech: 'adverb',
        definition: 'Before the time in question.',
        example: 'I have already finished my homework.',
      ),
      DictionaryEntry(
        word: 'also',
        partOfSpeech: 'adverb',
        definition: 'In addition; too.',
        example: 'She also speaks French.',
      ),
      DictionaryEntry(
        word: 'alter',
        partOfSpeech: 'verb',
        definition: 'To change or make different.',
        example: 'You can alter your plans if needed.',
      ),
      DictionaryEntry(
        word: 'always',
        partOfSpeech: 'adverb',
        definition: 'At all times; forever.',
        example: 'She is always happy.',
      ),
      DictionaryEntry(
        word: 'amaze',
        partOfSpeech: 'verb',
        definition: 'To fill with great surprise.',
        example: 'Her talent continues to amaze us.',
      ),
      DictionaryEntry(
        word: 'amazing',
        partOfSpeech: 'adjective',
        definition: 'Causing great surprise or wonder.',
        example: 'The view was amazing.',
      ),
      DictionaryEntry(
        word: 'among',
        partOfSpeech: 'preposition',
        definition: 'In the middle of; included in.',
        example: 'She was among friends.',
      ),
      DictionaryEntry(
        word: 'amount',
        partOfSpeech: 'noun',
        definition: 'A quantity of something.',
        example: 'A large amount of money was donated.',
      ),
      DictionaryEntry(
        word: 'ancient',
        partOfSpeech: 'adjective',
        definition: 'Belonging to very early times.',
        example: 'They visited an ancient temple.',
      ),
      DictionaryEntry(
        word: 'anger',
        partOfSpeech: 'noun',
        definition: 'A strong feeling of annoyance.',
        example: 'He could not hide his anger.',
      ),
      DictionaryEntry(
        word: 'angle',
        partOfSpeech: 'noun',
        definition: 'The space between two lines that meet.',
        example: 'The angle of the roof is steep.',
      ),
      DictionaryEntry(
        word: 'angry',
        partOfSpeech: 'adjective',
        definition: 'Feeling or showing strong annoyance.',
        example: 'She was angry about the decision.',
      ),
      DictionaryEntry(
        word: 'animal',
        partOfSpeech: 'noun',
        definition: 'A living creature that is not a plant.',
        example: 'Dogs are loyal animals.',
      ),
      DictionaryEntry(
        word: 'another',
        partOfSpeech: 'adjective',
        definition: 'One more; a different one.',
        example: 'Would you like another piece?',
      ),
      DictionaryEntry(
        word: 'answer',
        partOfSpeech: 'noun',
        definition: 'Something said in reaction to a question.',
        example: 'I do not know the answer.',
      ),
      DictionaryEntry(
        word: 'anticipate',
        partOfSpeech: 'verb',
        definition: 'To expect or predict.',
        example: 'We anticipate problems with the project.',
      ),
      DictionaryEntry(
        word: 'anxiety',
        partOfSpeech: 'noun',
        definition: 'A feeling of worry or nervousness.',
        example: 'She felt great anxiety before the exam.',
      ),
      DictionaryEntry(
        word: 'anxious',
        partOfSpeech: 'adjective',
        definition: 'Worried or nervous about something.',
        example: 'I am anxious about the results.',
      ),
      DictionaryEntry(
        word: 'anyone',
        partOfSpeech: 'pronoun',
        definition: 'Any person; whoever.',
        example: 'Anyone can join the club.',
      ),
      DictionaryEntry(
        word: 'anything',
        partOfSpeech: 'pronoun',
        definition: 'Any thing; whatever.',
        example: 'You can buy anything you want.',
      ),
      DictionaryEntry(
        word: 'anyway',
        partOfSpeech: 'adverb',
        definition: 'In any case; nevertheless.',
        example: 'I do not like it, but I will go anyway.',
      ),
      DictionaryEntry(
        word: 'anywhere',
        partOfSpeech: 'adverb',
        definition: 'In any place.',
        example: 'You can sit anywhere you like.',
      ),
      DictionaryEntry(
        word: 'apart',
        partOfSpeech: 'adverb',
        definition: 'Separately; at a distance.',
        example: 'The two houses are far apart.',
      ),
      DictionaryEntry(
        word: 'apartment',
        partOfSpeech: 'noun',
        definition: 'A set of rooms for living in.',
        example: 'She lives in a small apartment.',
      ),
      DictionaryEntry(
        word: 'apologize',
        partOfSpeech: 'verb',
        definition: 'To say sorry for a fault.',
        example: 'I apologize for being late.',
      ),
      DictionaryEntry(
        word: 'apparent',
        partOfSpeech: 'adjective',
        definition: 'Clearly seen or understood.',
        example: 'It was apparent that she was upset.',
      ),
      DictionaryEntry(
        word: 'appeal',
        partOfSpeech: 'verb',
        definition: 'To make a serious or urgent request.',
        example: 'They appealed for donations.',
      ),
      DictionaryEntry(
        word: 'appear',
        partOfSpeech: 'verb',
        definition: 'To come into sight; to become visible.',
        example: 'A figure appeared in the distance.',
      ),
      DictionaryEntry(
        word: 'appearance',
        partOfSpeech: 'noun',
        definition: 'The way someone or something looks.',
        example: 'Do not judge by appearance.',
      ),
      DictionaryEntry(
        word: 'appetite',
        partOfSpeech: 'noun',
        definition: 'A desire for food.',
        example: 'The walk gave me an appetite.',
      ),
      DictionaryEntry(
        word: 'apple',
        partOfSpeech: 'noun',
        definition: 'A round fruit with red or green skin.',
        example: 'She ate a red apple.',
      ),
      DictionaryEntry(
        word: 'apply',
        partOfSpeech: 'verb',
        definition: 'To put on or to put into use.',
        example: 'Apply the cream to your skin.',
      ),
      DictionaryEntry(
        word: 'appoint',
        partOfSpeech: 'verb',
        definition: 'To assign a job to someone.',
        example: 'They appointed him as manager.',
      ),
      DictionaryEntry(
        word: 'appointment',
        partOfSpeech: 'noun',
        definition: 'A scheduled meeting.',
        example: 'I have a doctor appointment.',
      ),
      DictionaryEntry(
        word: 'appreciate',
        partOfSpeech: 'verb',
        definition: 'To recognize the value of something.',
        example: 'I appreciate your help.',
      ),
      DictionaryEntry(
        word: 'approach',
        partOfSpeech: 'verb',
        definition: 'To come near or closer to.',
        example: 'The car approached the intersection.',
      ),
      DictionaryEntry(
        word: 'approve',
        partOfSpeech: 'verb',
        definition: 'To officially agree to something.',
        example: 'The committee approved the plan.',
      ),
      DictionaryEntry(
        word: 'approximate',
        partOfSpeech: 'adjective',
        definition: 'Close to the exact amount.',
        example: 'Give me an approximate cost.',
      ),
      DictionaryEntry(
        word: 'architect',
        partOfSpeech: 'noun',
        definition: 'A person who designs buildings.',
        example: 'The architect drew the floor plans.',
      ),
      DictionaryEntry(
        word: 'architecture',
        partOfSpeech: 'noun',
        definition: 'The design and style of buildings.',
        example: 'She studied architecture in college.',
      ),
      DictionaryEntry(
        word: 'area',
        partOfSpeech: 'noun',
        definition: 'A particular place or region.',
        example: 'This is a residential area.',
      ),
      DictionaryEntry(
        word: 'argue',
        partOfSpeech: 'verb',
        definition: 'To give reasons for or against something.',
        example: 'They argued about the best solution.',
      ),
      DictionaryEntry(
        word: 'argument',
        partOfSpeech: 'noun',
        definition: 'A dispute or disagreement.',
        example: 'They had an argument about money.',
      ),
      DictionaryEntry(
        word: 'arise',
        partOfSpeech: 'verb',
        definition: 'To come into existence; to get up.',
        example: 'Problems arose during the project.',
      ),
      DictionaryEntry(
        word: 'arm',
        partOfSpeech: 'noun',
        definition: 'The upper limb of the human body.',
        example: 'He broke his arm in the fall.',
      ),
      DictionaryEntry(
        word: 'army',
        partOfSpeech: 'noun',
        definition: 'A large group of trained soldiers.',
        example: 'The army defended the country.',
      ),
      DictionaryEntry(
        word: 'around',
        partOfSpeech: 'preposition',
        definition: 'On all sides of; surrounding.',
        example: 'They sat around the table.',
      ),
      DictionaryEntry(
        word: 'arrange',
        partOfSpeech: 'verb',
        definition: 'To put things in order.',
        example: 'Please arrange the books on the shelf.',
      ),
      DictionaryEntry(
        word: 'arrangement',
        partOfSpeech: 'noun',
        definition: 'A plan or preparation.',
        example: 'They made arrangements for the trip.',
      ),
      DictionaryEntry(
        word: 'arrest',
        partOfSpeech: 'verb',
        definition: 'To seize someone by legal authority.',
        example: 'Police arrested the suspect.',
      ),
      DictionaryEntry(
        word: 'arrival',
        partOfSpeech: 'noun',
        definition: 'The act of arriving.',
        example: 'We waited for her arrival.',
      ),
      DictionaryEntry(
        word: 'arrive',
        partOfSpeech: 'verb',
        definition: 'To reach a place.',
        example: 'We will arrive at noon.',
      ),
      DictionaryEntry(
        word: 'arrow',
        partOfSpeech: 'noun',
        definition: 'A thin pointed weapon or symbol.',
        example: 'Follow the arrow to find the way.',
      ),
      DictionaryEntry(
        word: 'art',
        partOfSpeech: 'noun',
        definition: 'Creative work such as paintings or sculptures.',
        example: 'She studied art in Paris.',
      ),
      DictionaryEntry(
        word: 'artist',
        partOfSpeech: 'noun',
        definition: 'A person who creates art.',
        example: 'The artist painted a beautiful portrait.',
      ),
      DictionaryEntry(
        word: 'artistic',
        partOfSpeech: 'adjective',
        definition: 'Relating to art or artists.',
        example: 'She has an artistic talent.',
      ),
      DictionaryEntry(
        word: 'ask',
        partOfSpeech: 'verb',
        definition: 'To request information.',
        example: 'Can I ask you a question?',
      ),
      DictionaryEntry(
        word: 'asleep',
        partOfSpeech: 'adjective',
        definition: 'In or into a state of sleep.',
        example: 'The baby is asleep.',
      ),
      DictionaryEntry(
        word: 'aspect',
        partOfSpeech: 'noun',
        definition: 'A particular part or feature.',
        example: 'Consider every aspect of the problem.',
      ),
      DictionaryEntry(
        word: 'assemble',
        partOfSpeech: 'verb',
        definition: 'To gather together.',
        example: 'They assembled for the meeting.',
      ),
      DictionaryEntry(
        word: 'assert',
        partOfSpeech: 'verb',
        definition: 'To state strongly or clearly.',
        example: 'She asserted her innocence.',
      ),
      DictionaryEntry(
        word: 'assess',
        partOfSpeech: 'verb',
        definition: 'To evaluate or estimate.',
        example: 'We need to assess the damage.',
      ),
      DictionaryEntry(
        word: 'assign',
        partOfSpeech: 'verb',
        definition: 'To give or allot to someone.',
        example: 'The teacher assigned homework.',
      ),
      DictionaryEntry(
        word: 'assist',
        partOfSpeech: 'verb',
        definition: 'To help or support.',
        example: 'Can you assist me with this task?',
      ),
      DictionaryEntry(
        word: 'assistance',
        partOfSpeech: 'noun',
        definition: 'Help or support.',
        example: 'Thank you for your assistance.',
      ),
      DictionaryEntry(
        word: 'associate',
        partOfSpeech: 'verb',
        definition: 'To connect in one mind.',
        example: 'Rain always associates with gloomy days.',
      ),
      DictionaryEntry(
        word: 'association',
        partOfSpeech: 'noun',
        definition: 'A group of people with common interests.',
        example: 'She joined the alumni association.',
      ),
      DictionaryEntry(
        word: 'assume',
        partOfSpeech: 'verb',
        definition: 'To accept as true without proof.',
        example: 'I assume you will be there.',
      ),
      DictionaryEntry(
        word: 'assure',
        partOfSpeech: 'verb',
        definition: 'To promise or make certain.',
        example: 'I can assure you of our support.',
      ),
      DictionaryEntry(
        word: 'astonish',
        partOfSpeech: 'verb',
        definition: 'To surprise or amaze greatly.',
        example: 'The news astonished everyone.',
      ),
      DictionaryEntry(
        word: 'athlete',
        partOfSpeech: 'noun',
        definition: 'A person skilled in sports.',
        example: 'The athlete won the gold medal.',
      ),
      DictionaryEntry(
        word: 'atmosphere',
        partOfSpeech: 'noun',
        definition: 'The air surrounding the earth.',
        example: 'The atmosphere is polluted.',
      ),
      DictionaryEntry(
        word: 'attach',
        partOfSpeech: 'verb',
        definition: 'To fasten or join together.',
        example: 'Attach the file to the email.',
      ),
      DictionaryEntry(
        word: 'attack',
        partOfSpeech: 'verb',
        definition: 'To use violence against.',
        example: 'The army attacked at dawn.',
      ),
      DictionaryEntry(
        word: 'attempt',
        partOfSpeech: 'verb',
        definition: 'To try to do something.',
        example: 'She attempted to climb the mountain.',
      ),
      DictionaryEntry(
        word: 'attend',
        partOfSpeech: 'verb',
        definition: 'To be present at an event.',
        example: 'Please attend the meeting.',
      ),
      DictionaryEntry(
        word: 'attention',
        partOfSpeech: 'noun',
        definition: 'The act of focusing the mind.',
        example: 'Pay attention to the teacher.',
      ),
      DictionaryEntry(
        word: 'attitude',
        partOfSpeech: 'noun',
        definition: 'A way of thinking or behaving.',
        example: 'She has a positive attitude.',
      ),
      DictionaryEntry(
        word: 'attorney',
        partOfSpeech: 'noun',
        definition: 'A lawyer authorized to act for others.',
        example: 'Hire an attorney for the case.',
      ),
      DictionaryEntry(
        word: 'attract',
        partOfSpeech: 'verb',
        definition: 'To cause to come closer.',
        example: 'The advertisement attract many customers.',
      ),
      DictionaryEntry(
        word: 'attraction',
        partOfSpeech: 'noun',
        definition: 'Something that draws interest.',
        example: 'The main attraction was the concert.',
      ),
      DictionaryEntry(
        word: 'attractive',
        partOfSpeech: 'adjective',
        definition: 'Pleasing or appealing to the eye.',
        example: 'She is very attractive.',
      ),
      DictionaryEntry(
        word: 'audience',
        partOfSpeech: 'noun',
        definition: 'A group of people watching or listening.',
        example: 'The audience applauded loudly.',
      ),
      DictionaryEntry(
        word: 'author',
        partOfSpeech: 'noun',
        definition: 'A person who writes books.',
        example: 'The author signed copies of her book.',
      ),
      DictionaryEntry(
        word: 'authority',
        partOfSpeech: 'noun',
        definition: 'The power or right to give orders.',
        example: 'She has the authority to make decisions.',
      ),
      DictionaryEntry(
        word: 'automatic',
        partOfSpeech: 'adjective',
        definition: 'Working by itself without human control.',
        example: 'The door is automatic.',
      ),
      DictionaryEntry(
        word: 'available',
        partOfSpeech: 'adjective',
        definition: 'Able to be obtained or used.',
        example: 'Is the book available in stores?',
      ),
      DictionaryEntry(
        word: 'average',
        partOfSpeech: 'noun',
        definition: 'A number expressing typical value.',
        example: 'The average temperature was 75 degrees.',
      ),
      DictionaryEntry(
        word: 'avoid',
        partOfSpeech: 'verb',
        definition: 'To keep away from.',
        example: 'Try to avoid smoking.',
      ),
      DictionaryEntry(
        word: 'awake',
        partOfSpeech: 'verb',
        definition: 'To stop sleeping.',
        example: 'Please awake the children.',
      ),
      DictionaryEntry(
        word: 'award',
        partOfSpeech: 'noun',
        definition: 'A prize given for achievement.',
        example: 'She won the award for best actress.',
      ),
      DictionaryEntry(
        word: 'aware',
        partOfSpeech: 'adjective',
        definition: 'Having knowledge of something.',
        example: 'Are you aware of the rules?',
      ),
      DictionaryEntry(
        word: 'away',
        partOfSpeech: 'adverb',
        definition: 'To or at a distance from a place.',
        example: 'Go away from here.',
      ),
      DictionaryEntry(
        word: 'awful',
        partOfSpeech: 'adjective',
        definition: 'Very bad or unpleasant.',
        example: 'The weather was awful.',
      ),
      ..._buildAdditionalDictionaryEntries(),
    ];

    entries.sort((a, b) => a.word.compareTo(b.word));
    return entries;
  }

  static List<DictionaryEntry> _buildAdditionalDictionaryEntries() {
    return [
      DictionaryEntry(
        word: 'balance',
        partOfSpeech: 'noun',
        definition: 'A state in which different elements are equal or stable.',
        example: 'She kept her balance on the narrow beam.',
      ),
      DictionaryEntry(
        word: 'bamboo',
        partOfSpeech: 'noun',
        definition: 'A tall tropical plant with hard hollow stems.',
        example: 'The fence was made from bamboo.',
      ),
      DictionaryEntry(
        word: 'brave',
        partOfSpeech: 'adjective',
        definition: 'Ready to face danger or difficulty with courage.',
        example: 'The brave firefighter entered the building.',
      ),
      DictionaryEntry(
        word: 'camera',
        partOfSpeech: 'noun',
        definition: 'A device used for taking photographs or videos.',
        example: 'He brought his camera to the trip.',
      ),
      DictionaryEntry(
        word: 'careful',
        partOfSpeech: 'adjective',
        definition: 'Taking great care to avoid harm or mistakes.',
        example: 'Be careful when crossing the road.',
      ),
      DictionaryEntry(
        word: 'custom',
        partOfSpeech: 'noun',
        definition: 'A traditional practice followed by a group of people.',
        example: 'It is a local custom to remove shoes indoors.',
      ),
      DictionaryEntry(
        word: 'dance',
        partOfSpeech: 'verb',
        definition: 'To move rhythmically to music.',
        example: 'They love to dance at family parties.',
      ),
      DictionaryEntry(
        word: 'decide',
        partOfSpeech: 'verb',
        definition: 'To make a choice after thinking about options.',
        example: 'We need to decide before noon.',
      ),
      DictionaryEntry(
        word: 'dream',
        partOfSpeech: 'noun',
        definition: 'A series of thoughts or images during sleep.',
        example: 'She had a strange dream last night.',
      ),
      DictionaryEntry(
        word: 'eager',
        partOfSpeech: 'adjective',
        definition: 'Very interested and excited about doing something.',
        example: 'The students were eager to learn.',
      ),
      DictionaryEntry(
        word: 'earth',
        partOfSpeech: 'noun',
        definition: 'The planet on which we live.',
        example: 'The earth moves around the sun.',
      ),
      DictionaryEntry(
        word: 'effort',
        partOfSpeech: 'noun',
        definition: 'A serious attempt to do something.',
        example: 'Your effort will lead to improvement.',
      ),
      DictionaryEntry(
        word: 'fabric',
        partOfSpeech: 'noun',
        definition: 'Cloth or material made by weaving or knitting.',
        example: 'This fabric feels very soft.',
      ),
      DictionaryEntry(
        word: 'famous',
        partOfSpeech: 'adjective',
        definition: 'Known by many people.',
        example: 'The city is famous for its beaches.',
      ),
      DictionaryEntry(
        word: 'future',
        partOfSpeech: 'noun',
        definition: 'The time that is yet to come.',
        example: 'She is planning for her future.',
      ),
      DictionaryEntry(
        word: 'garden',
        partOfSpeech: 'noun',
        definition: 'A piece of ground used for growing plants.',
        example: 'They planted roses in the garden.',
      ),
      DictionaryEntry(
        word: 'gentle',
        partOfSpeech: 'adjective',
        definition: 'Mild, kind, or soft in action or effect.',
        example: 'Use a gentle voice with the child.',
      ),
      DictionaryEntry(
        word: 'glow',
        partOfSpeech: 'verb',
        definition: 'To give out a steady light.',
        example: 'The lantern began to glow in the dark.',
      ),
      DictionaryEntry(
        word: 'habit',
        partOfSpeech: 'noun',
        definition: 'Something a person does regularly.',
        example: 'Reading at night is a good habit.',
      ),
      DictionaryEntry(
        word: 'harvest',
        partOfSpeech: 'noun',
        definition: 'The process or time of gathering crops.',
        example: 'The harvest was better this year.',
      ),
      DictionaryEntry(
        word: 'honest',
        partOfSpeech: 'adjective',
        definition: 'Truthful and fair in behavior.',
        example: 'He gave an honest answer.',
      ),
      DictionaryEntry(
        word: 'idea',
        partOfSpeech: 'noun',
        definition: 'A thought, plan, or suggestion.',
        example: 'That is a brilliant idea.',
      ),
      DictionaryEntry(
        word: 'imagine',
        partOfSpeech: 'verb',
        definition: 'To form a picture or idea in the mind.',
        example: 'Can you imagine living by the sea?',
      ),
      DictionaryEntry(
        word: 'island',
        partOfSpeech: 'noun',
        definition: 'A piece of land surrounded by water.',
        example: 'They traveled to a tropical island.',
      ),
      DictionaryEntry(
        word: 'jacket',
        partOfSpeech: 'noun',
        definition: 'A short coat worn on the upper body.',
        example: 'He wore a jacket because it was cold.',
      ),
      DictionaryEntry(
        word: 'journey',
        partOfSpeech: 'noun',
        definition: 'An act of traveling from one place to another.',
        example: 'The journey took six hours.',
      ),
      DictionaryEntry(
        word: 'justice',
        partOfSpeech: 'noun',
        definition: 'Fair treatment under the law.',
        example: 'The judge worked to protect justice.',
      ),
      DictionaryEntry(
        word: 'keen',
        partOfSpeech: 'adjective',
        definition: 'Highly interested, eager, or sharp.',
        example: 'She has a keen interest in science.',
      ),
      DictionaryEntry(
        word: 'kernel',
        partOfSpeech: 'noun',
        definition: 'The inner part or essential core of something.',
        example: 'There is truth in the kernel of that story.',
      ),
      DictionaryEntry(
        word: 'kindness',
        partOfSpeech: 'noun',
        definition: 'The quality of being friendly and generous.',
        example: 'Her kindness made everyone comfortable.',
      ),
      DictionaryEntry(
        word: 'ladder',
        partOfSpeech: 'noun',
        definition: 'A piece of equipment used for climbing up and down.',
        example: 'He climbed the ladder carefully.',
      ),
      DictionaryEntry(
        word: 'language',
        partOfSpeech: 'noun',
        definition: 'A system of communication using words or signs.',
        example: 'English is an international language.',
      ),
      DictionaryEntry(
        word: 'lesson',
        partOfSpeech: 'noun',
        definition: 'A period of learning or teaching.',
        example: 'Today’s lesson is about verbs.',
      ),
      DictionaryEntry(
        word: 'magic',
        partOfSpeech: 'noun',
        definition: 'The use of mysterious or supernatural powers.',
        example: 'The story is full of magic.',
      ),
      DictionaryEntry(
        word: 'market',
        partOfSpeech: 'noun',
        definition: 'A place where people buy and sell goods.',
        example: 'We bought fruit at the market.',
      ),
      DictionaryEntry(
        word: 'memory',
        partOfSpeech: 'noun',
        definition: 'The ability to remember information or experiences.',
        example: 'That song brings back a happy memory.',
      ),
      DictionaryEntry(
        word: 'nation',
        partOfSpeech: 'noun',
        definition: 'A large community of people sharing the same country.',
        example: 'The nation celebrated the holiday.',
      ),
      DictionaryEntry(
        word: 'nature',
        partOfSpeech: 'noun',
        definition: 'The physical world and all living things.',
        example: 'They spent the weekend in nature.',
      ),
      DictionaryEntry(
        word: 'noble',
        partOfSpeech: 'adjective',
        definition: 'Having high moral qualities and honor.',
        example: 'It was a noble act of service.',
      ),
      DictionaryEntry(
        word: 'object',
        partOfSpeech: 'noun',
        definition: 'A thing that can be seen or touched.',
        example: 'The shiny object caught my attention.',
      ),
      DictionaryEntry(
        word: 'ocean',
        partOfSpeech: 'noun',
        definition: 'A vast body of salt water.',
        example: 'The ocean was calm at sunset.',
      ),
      DictionaryEntry(
        word: 'option',
        partOfSpeech: 'noun',
        definition: 'A choice or possible course of action.',
        example: 'This is our best option right now.',
      ),
      DictionaryEntry(
        word: 'package',
        partOfSpeech: 'noun',
        definition: 'A wrapped parcel or bundle.',
        example: 'The package arrived this morning.',
      ),
      DictionaryEntry(
        word: 'patient',
        partOfSpeech: 'adjective',
        definition: 'Able to accept delays without getting upset.',
        example: 'Please be patient while we fix the issue.',
      ),
      DictionaryEntry(
        word: 'puzzle',
        partOfSpeech: 'noun',
        definition: 'A problem or game designed to test thinking.',
        example: 'The puzzle took an hour to finish.',
      ),
      DictionaryEntry(
        word: 'quality',
        partOfSpeech: 'noun',
        definition: 'The standard of how good something is.',
        example: 'This product has excellent quality.',
      ),
      DictionaryEntry(
        word: 'quarter',
        partOfSpeech: 'noun',
        definition: 'One of four equal parts of something.',
        example: 'A quarter of the class was absent.',
      ),
      DictionaryEntry(
        word: 'quiet',
        partOfSpeech: 'adjective',
        definition: 'Making little or no noise.',
        example: 'The library is a quiet place to study.',
      ),
      DictionaryEntry(
        word: 'radio',
        partOfSpeech: 'noun',
        definition: 'A device used for receiving sound broadcasts.',
        example: 'He listened to the news on the radio.',
      ),
      DictionaryEntry(
        word: 'reason',
        partOfSpeech: 'noun',
        definition: 'A cause, explanation, or justification.',
        example: 'Tell me the reason for your choice.',
      ),
      DictionaryEntry(
        word: 'river',
        partOfSpeech: 'noun',
        definition: 'A large natural stream of water.',
        example: 'The river flows through the town.',
      ),
      DictionaryEntry(
        word: 'safety',
        partOfSpeech: 'noun',
        definition: 'The condition of being protected from harm.',
        example: 'Safety is our top priority.',
      ),
      DictionaryEntry(
        word: 'school',
        partOfSpeech: 'noun',
        definition: 'A place where people go to learn.',
        example: 'The children walked to school.',
      ),
      DictionaryEntry(
        word: 'system',
        partOfSpeech: 'noun',
        definition: 'A set of connected parts working together.',
        example: 'The new system is faster and easier to use.',
      ),
      DictionaryEntry(
        word: 'table',
        partOfSpeech: 'noun',
        definition: 'A piece of furniture with a flat top.',
        example: 'The books are on the table.',
      ),
      DictionaryEntry(
        word: 'talent',
        partOfSpeech: 'noun',
        definition: 'A natural skill or ability.',
        example: 'She has a talent for drawing.',
      ),
      DictionaryEntry(
        word: 'travel',
        partOfSpeech: 'verb',
        definition: 'To go from one place to another.',
        example: 'They plan to travel next month.',
      ),
      DictionaryEntry(
        word: 'umbrella',
        partOfSpeech: 'noun',
        definition: 'A device used for protection from rain or sun.',
        example: 'Take an umbrella because it might rain.',
      ),
      DictionaryEntry(
        word: 'unique',
        partOfSpeech: 'adjective',
        definition: 'Being the only one of its kind.',
        example: 'Each painting has a unique style.',
      ),
      DictionaryEntry(
        word: 'useful',
        partOfSpeech: 'adjective',
        definition: 'Helpful for a practical purpose.',
        example: 'This guide is very useful for beginners.',
      ),
      DictionaryEntry(
        word: 'vacation',
        partOfSpeech: 'noun',
        definition: 'A period of time spent отдыхing or traveling.',
        example: 'We are saving money for a vacation.',
      ),
      DictionaryEntry(
        word: 'value',
        partOfSpeech: 'noun',
        definition: 'The importance, worth, or usefulness of something.',
        example: 'We value honesty in our team.',
      ),
      DictionaryEntry(
        word: 'victory',
        partOfSpeech: 'noun',
        definition: 'Success in a battle, game, or competition.',
        example: 'The team celebrated its victory.',
      ),
      DictionaryEntry(
        word: 'wander',
        partOfSpeech: 'verb',
        definition: 'To move around without a fixed direction.',
        example: 'They wandered through the old town.',
      ),
      DictionaryEntry(
        word: 'warmth',
        partOfSpeech: 'noun',
        definition: 'A pleasant level of heat or friendliness.',
        example: 'She greeted us with warmth.',
      ),
      DictionaryEntry(
        word: 'window',
        partOfSpeech: 'noun',
        definition: 'An opening in a wall fitted with glass.',
        example: 'Open the window to let in air.',
      ),
      DictionaryEntry(
        word: 'xylophone',
        partOfSpeech: 'noun',
        definition: 'A musical instrument with wooden bars.',
        example: 'The child played a tune on the xylophone.',
      ),
      DictionaryEntry(
        word: 'x-ray',
        partOfSpeech: 'noun',
        definition:
            'A form of radiation used to create images inside the body.',
        example: 'The doctor ordered an x-ray of his arm.',
      ),
      DictionaryEntry(
        word: 'xenial',
        partOfSpeech: 'adjective',
        definition: 'Friendly and welcoming to guests.',
        example: 'The host was warm and xenial all evening.',
      ),
      DictionaryEntry(
        word: 'yard',
        partOfSpeech: 'noun',
        definition: 'An outdoor area next to a house or building.',
        example: 'The children played in the yard.',
      ),
      DictionaryEntry(
        word: 'yearn',
        partOfSpeech: 'verb',
        definition: 'To long deeply for something.',
        example: 'Many people yearn for peace and stability.',
      ),
      DictionaryEntry(
        word: 'youth',
        partOfSpeech: 'noun',
        definition: 'The period of life when a person is young.',
        example: 'He spent his youth in the countryside.',
      ),
      DictionaryEntry(
        word: 'zebra',
        partOfSpeech: 'noun',
        definition: 'An African animal with black-and-white stripes.',
        example: 'We saw a zebra at the zoo.',
      ),
      DictionaryEntry(
        word: 'zeal',
        partOfSpeech: 'noun',
        definition: 'Great energy and enthusiasm for something.',
        example: 'She worked with zeal on the project.',
      ),
      DictionaryEntry(
        word: 'zone',
        partOfSpeech: 'noun',
        definition: 'An area with a particular purpose or feature.',
        example: 'This zone is for loading only.',
      ),
    ];
  }

  void _filterWords(String query) {
    _applyFilters(query: query);
  }

  void _selectLetter(String letter) {
    setState(() {
      _selectedLetter = letter;
      _selectedWord = null;
      _filteredWords = _getFilteredWords(
        query: _searchController.text,
        selectedLetter: letter,
      );
    });
  }

  void _applyFilters({required String query}) {
    setState(() {
      _selectedWord = null;
      _filteredWords = _getFilteredWords(
        query: query,
        selectedLetter: _selectedLetter,
      );
    });
  }

  List<DictionaryEntry> _getFilteredWords({
    required String query,
    required String selectedLetter,
  }) {
    return _dictionary.where((entry) {
      final matchesQuery =
          query.isEmpty ||
          entry.word.toLowerCase().contains(query.toLowerCase());
      final matchesLetter =
          selectedLetter == 'All' ||
          entry.word.toUpperCase().startsWith(selectedLetter);
      return matchesQuery && matchesLetter;
    }).toList();
  }

  void _selectWord(DictionaryEntry entry) {
    setState(() {
      _selectedWord = entry;
    });
  }

  @override
  Widget build(BuildContext context) {
    const pinkColor = Color(0xFFFFB6C1);
    const darkPinkColor = Color(0xFFFF69B4);
    const whiteColor = Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GenZ Slang Dictionary',
          style: TextStyle(
            fontFamily: 'QilkaBold',
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [pinkColor, Color(0xFFFFCCE5)],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                decoration: BoxDecoration(
                  color: whiteColor.withAlpha(230),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: darkPinkColor.withAlpha(50),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(
                    fontFamily: 'QilkaBold',
                    color: darkPinkColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search for a word...',
                    hintStyle: TextStyle(
                      fontFamily: 'QilkaBold',
                      color: Colors.grey[400],
                    ),
                    prefixIcon: const Icon(Icons.search, color: darkPinkColor),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: darkPinkColor),
                            onPressed: () {
                              _searchController.clear();
                              _filterWords('');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    filled: false,
                  ),
                  onChanged: _filterWords,
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                children: _alphabet.map((letter) {
                  final isSelected = _selectedLetter == letter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        letter,
                        style: TextStyle(
                          fontFamily: 'QilkaBold',
                          color: isSelected ? whiteColor : darkPinkColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (_) => _selectLetter(letter),
                      selectedColor: darkPinkColor,
                      backgroundColor: whiteColor.withAlpha(230),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide.none,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _filteredWords.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search_off,
                            size: 80,
                            color: darkPinkColor,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No words found',
                            style: TextStyle(
                              fontFamily: 'QilkaBold',
                              color: darkPinkColor,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    )
                  : _selectedWord == null
                  ? _buildWordList()
                  : _buildWordDetail(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWordList() {
    const darkPinkColor = Color(0xFFFF69B4);
    const whiteColor = Colors.white;

    return ListView.builder(
      itemCount: _filteredWords.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (context, index) {
        final entry = _filteredWords[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 4,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  whiteColor.withAlpha(230),
                  Colors.white.withAlpha(200),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: darkPinkColor,
                radius: 22,
                child: Text(
                  entry.word[0].toUpperCase(),
                  style: const TextStyle(
                    color: whiteColor,
                    fontFamily: 'QilkaBold',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                entry.word,
                style: const TextStyle(
                  fontFamily: 'QilkaBold',
                  color: darkPinkColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                entry.partOfSpeech,
                style: TextStyle(
                  fontFamily: 'QilkaBold',
                  color: Colors.grey[500],
                  fontSize: 12,
                ),
              ),
              trailing: const Icon(Icons.chevron_right, color: darkPinkColor),
              onTap: () => _selectWord(entry),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWordDetail() {
    const darkPinkColor = Color(0xFFFF69B4);
    const whiteColor = Colors.white;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            elevation: 8,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [darkPinkColor, Color(0xFFFF1493)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _selectedWord!.word,
                          style: const TextStyle(
                            fontFamily: 'QilkaBold',
                            color: whiteColor,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: whiteColor.withAlpha(50),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: whiteColor),
                          onPressed: () {
                            setState(() {
                              _selectedWord = null;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: whiteColor.withAlpha(50),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      _selectedWord!.partOfSpeech,
                      style: const TextStyle(
                        fontFamily: 'QilkaBold',
                        color: whiteColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Definition',
                    style: TextStyle(
                      fontFamily: 'QilkaBold',
                      color: whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _selectedWord!.definition,
                    style: const TextStyle(
                      fontFamily: 'QilkaBold',
                      color: whiteColor,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Example',
                    style: TextStyle(
                      fontFamily: 'QilkaBold',
                      color: whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: whiteColor.withAlpha(50),
                      borderRadius: BorderRadius.circular(8),
                      border: Border(
                        left: BorderSide(color: whiteColor, width: 4),
                      ),
                    ),
                    child: Text(
                      '"${_selectedWord!.example}"',
                      style: const TextStyle(
                        fontFamily: 'QilkaBold',
                        color: whiteColor,
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
