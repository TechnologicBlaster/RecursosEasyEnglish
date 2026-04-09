import 'dart:math';

// Datos para las lecciones, juegos y quizes
class EnglishData {
  // ========== LECCIONES POR LIBROS (1-6) ==========
  static final List<Map<String, dynamic>> bookLessons = [
    {
  'id': 1,
  'title': 'Book 1: BWES Level One',
  'description': 'Comprehensive exam covering essential English topics',
  'icon': '📘',
  'color': 0xFF112233, // Azul
  'type': 'exam', // Nuevo tipo para identificar que es un examen
  'totalQuestions': 40,
  'passingScore': 70, // Porcentaje para aprobar
  'gradingScale': {
    '1-2': 'Ni siquiera lo estás intentando',
    '3-4': 'Reprobado',
    '5-6': 'No está tan mal, pero te falta por mejorar',
    '7-8': 'Bien',
    '9': 'Excelente',
    '10': '¡Perfecto!'
  },
  'exercises': [
    // === SECCIÓN 1: Cómo presentarse a sí mismo (5 preguntas) ===
    {
      'id': 101,
      'section': 'Presentaciones',
      'question': 'How do you introduce yourself in English?',
      'options': [
        'My name is...', 
        'I am...', 
        'Both are correct', 
        'Hello name'
      ],
      'correct': 2,
      'explanation': 'Both "My name is..." and "I am..." are correct ways to introduce yourself.',
      'difficulty': 1,
    },
    {
      'id': 102,
      'section': 'Presentaciones',
      'question': 'Complete: "Nice ___ meet you."',
      'options': ['too', 'to', 'two', 'for'],
      'correct': 1,
      'explanation': '"Nice to meet you" is the correct phrase when meeting someone.',
      'difficulty': 1,
    },
    {
      'id': 103,
      'section': 'Presentaciones',
      'question': 'What is "¿Cómo te llamas?" in English?',
      'options': [
        'How are you?', 
        'What is your name?', 
        'Where are you from?', 
        'How old are you?'
      ],
      'correct': 1,
      'explanation': '"¿Cómo te llamas?" means "What is your name?"',
      'difficulty': 1,
    },
    {
      'id': 104,
      'section': 'Presentaciones',
      'question': 'How do you ask someone\'s name politely?',
      'options': [
        'What your name?', 
        'What is your name?', 
        'You name?', 
        'Name you?'
      ],
      'correct': 1,
      'explanation': '"What is your name?" is the correct polite form.',
      'difficulty': 1,
    },
    {
      'id': 105,
      'section': 'Presentaciones',
      'question': 'What is the correct response to "Nice to meet you"?',
      'options': [
        'Nice to meet you too', 
        'Thank you', 
        'Goodbye', 
        'Hello'
      ],
      'correct': 0,
      'explanation': '"Nice to meet you too" is the appropriate response.',
      'difficulty': 1,
    },

    // === SECCIÓN 2: Hablar sobre edades y números (5 preguntas) ===
    {
      'id': 106,
      'section': 'Edades y Números',
      'question': 'How do you ask someone\'s age in English?',
      'options': [
        'How years you have?', 
        'How old are you?', 
        'What is your age?', 
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': '"How old are you?" and "What is your age?" are both correct.',
      'difficulty': 1,
    },
    {
      'id': 107,
      'section': 'Edades y Números',
      'question': 'Complete: "I ___ 25 years old."',
      'options': ['is', 'are', 'am', 'have'],
      'correct': 2,
      'explanation': '"I am 25 years old" is the correct form.',
      'difficulty': 1,
    },
    {
      'id': 108,
      'section': 'Edades y Números',
      'question': 'What number is "Seventeen"?',
      'options': ['16', '17', '18', '19'],
      'correct': 1,
      'explanation': '"Seventeen" is the number 17.',
      'difficulty': 1,
    },
    {
      'id': 109,
      'section': 'Edades y Números',
      'question': 'How do you say "Tengo 30 años" in English?',
      'options': [
        'I have 30 years', 
        'I am 30 years old', 
        'I 30 years', 
        'My age 30'
      ],
      'correct': 1,
      'explanation': '"I am 30 years old" is the correct translation.',
      'difficulty': 1,
    },
    {
      'id': 110,
      'section': 'Edades y Números',
      'question': 'What is the correct way to write "22" in English?',
      'options': [
        'Twenty-two', 
        'Twenty two', 
        'Twentysecond', 
        'Twoty-two'
      ],
      'correct': 0,
      'explanation': '"Twenty-two" is the correct spelling with a hyphen.',
      'difficulty': 1,
    },

    // === SECCIÓN 3: Hablar de profesiones/trabajos (5 preguntas) ===
    {
      'id': 111,
      'section': 'Profesiones',
      'question': 'How do you ask about someone\'s job in English?',
      'options': [
        'What is your job?', 
        'What do you do?', 
        'What do you work?', 
        'Both 1 and 2'
      ],
      'correct': 3,
      'explanation': '"What is your job?" and "What do you do?" are both correct.',
      'difficulty': 1,
    },
    {
      'id': 112,
      'section': 'Profesiones',
      'question': 'Complete: "She ___ a doctor."',
      'options': ['work', 'is', 'are', 'am'],
      'correct': 1,
      'explanation': '"She is a doctor" is the correct form.',
      'difficulty': 1,
    },
    {
      'id': 113,
      'section': 'Profesiones',
      'question': 'What is "Ingeniero" in English?',
      'options': ['Engineer', 'Architect', 'Builder', 'Technician'],
      'correct': 0,
      'explanation': '"Ingeniero" means "Engineer" in English.',
      'difficulty': 1,
    },
    {
      'id': 114,
      'section': 'Profesiones',
      'question': 'How do you say "Trabajo en una oficina" in English?',
      'options': [
        'I work in an office', 
        'I work office', 
        'My work office', 
        'I am office'
      ],
      'correct': 0,
      'explanation': '"I work in an office" is the correct translation.',
      'difficulty': 1,
    },
    {
      'id': 115,
      'section': 'Profesiones',
      'question': 'Which of these is a profession?',
      'options': ['Teacher', 'Table', 'Apple', 'Blue'],
      'correct': 0,
      'explanation': '"Teacher" is a profession.',
      'difficulty': 1,
    },

    // === SECCIÓN 4: Hablar de nacionalidades/lugares de origen (5 preguntas) ===
    {
      'id': 116,
      'section': 'Nacionalidades',
      'question': 'How do you ask "¿De dónde eres?" in English?',
      'options': [
        'Where you from?', 
        'Where are you from?', 
        'From where you are?', 
        'You from where?'
      ],
      'correct': 1,
      'explanation': '"Where are you from?" is the correct way to ask about someone\'s origin.',
      'difficulty': 1,
    },
    {
      'id': 117,
      'section': 'Nacionalidades',
      'question': 'Complete: "She is ___ Italy."',
      'options': ['from', 'in', 'at', 'of'],
      'correct': 0,
      'explanation': '"She is from Italy" indicates her origin.',
      'difficulty': 1,
    },
    {
      'id': 118,
      'section': 'Nacionalidades',
      'question': 'What is the nationality of someone from the United States?',
      'options': ['United', 'American', 'US', 'Statesian'],
      'correct': 1,
      'explanation': 'Someone from the United States is "American".',
      'difficulty': 1,
    },
    {
      'id': 119,
      'section': 'Nacionalidades',
      'question': 'How do you say "Soy de México" in English?',
      'options': [
        'I from Mexico', 
        'I am Mexico', 
        'I am from Mexico', 
        'Mexico I am'
      ],
      'correct': 2,
      'explanation': '"I am from Mexico" is the correct way to say your origin.',
      'difficulty': 1,
    },
    {
      'id': 120,
      'section': 'Nacionalidades',
      'question': 'What is the nationality of someone from Japan?',
      'options': ['Japan', 'Japanese', 'Jap', 'Nippon'],
      'correct': 1,
      'explanation': 'Someone from Japan is "Japanese".',
      'difficulty': 1,
    },

    // === SECCIÓN 5: Repaso de presente progresivo (5 preguntas) ===
    {
      'id': 121,
      'section': 'Presente Progresivo',
      'question': 'Complete: "I ___ studying English now."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 2,
      'explanation': '"I am studying" is the present progressive form.',
      'difficulty': 2,
    },
    {
      'id': 122,
      'section': 'Presente Progresivo',
      'question': 'Complete: "She ___ working at the moment."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': '"She is working" is the correct present progressive form.',
      'difficulty': 2,
    },
    {
      'id': 123,
      'section': 'Presente Progresivo',
      'question': 'What is the correct negative form of "He is eating"?',
      'options': [
        'He not is eating', 
        'He is not eating', 
        'He isn\'t eating', 
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': '"He is not eating" and "He isn\'t eating" are both correct.',
      'difficulty': 2,
    },
    {
      'id': 124,
      'section': 'Presente Progresivo',
      'question': 'How do you form the present progressive?',
      'options': [
        'Subject + verb + -ing', 
        'Subject + to be + verb + -ing', 
        'Subject + verb', 
        'Subject + will + verb'
      ],
      'correct': 1,
      'explanation': 'Present progressive is formed with: subject + to be + verb + -ing',
      'difficulty': 2,
    },
    {
      'id': 125,
      'section': 'Presente Progresivo',
      'question': 'Complete: "They ___ playing football right now."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': '"They are playing" is the correct form.',
      'difficulty': 2,
    },

    // === SECCIÓN 6: Uso de Can y Will (positivo, negativo, presente y pasado) (5 preguntas) ===
    {
      'id': 126,
      'section': 'Can y Will',
      'question': 'Complete: "I ___ speak English." (ability)',
      'options': ['can', 'will', 'could', 'would'],
      'correct': 0,
      'explanation': '"Can" is used to express ability in the present.',
      'difficulty': 2,
    },
    {
      'id': 127,
      'section': 'Can y Will',
      'question': 'Complete: "I ___ help you tomorrow." (future intention)',
      'options': ['can', 'will', 'could', 'would'],
      'correct': 1,
      'explanation': '"Will" is used for future intentions.',
      'difficulty': 2,
    },
    {
      'id': 128,
      'section': 'Can y Will',
      'question': 'What is the negative form of "can"?',
      'options': ['cannot', 'can\'t', 'can not', 'All are correct'],
      'correct': 3,
      'explanation': 'All forms are correct: "cannot", "can\'t", "can not".',
      'difficulty': 2,
    },
    {
      'id': 129,
      'section': 'Can y Will',
      'question': 'Complete: "When I was a child, I ___ run fast." (past ability)',
      'options': ['can', 'will', 'could', 'would'],
      'correct': 2,
      'explanation': '"Could" is the past form of "can" for ability.',
      'difficulty': 2,
    },
    {
      'id': 130,
      'section': 'Can y Will',
      'question': 'Complete: "She said she ___ come to the party." (past of will)',
      'options': ['can', 'will', 'could', 'would'],
      'correct': 3,
      'explanation': '"Would" is the past form of "will" for future in the past.',
      'difficulty': 2,
    },

    // === SECCIÓN 7: Preguntas sobre planes a futuro (5 preguntas) ===
    {
      'id': 131,
      'section': 'Planes a Futuro',
      'question': 'How do you ask about future plans in English?',
      'options': [
        'What you do tomorrow?', 
        'What are you going to do tomorrow?', 
        'What will you do tomorrow?', 
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'Both "going to" and "will" are correct for asking about future plans.',
      'difficulty': 2,
    },
    {
      'id': 132,
      'section': 'Planes a Futuro',
      'question': 'Complete: "I ___ visit my grandmother next weekend." (plan)',
      'options': ['am going to', 'will', 'can', 'Both 1 and 2'],
      'correct': 3,
      'explanation': 'Both "am going to" and "will" can express future plans.',
      'difficulty': 2,
    },
    {
      'id': 133,
      'section': 'Planes a Futuro',
      'question': 'What is the correct question for "She will travel to London"?',
      'options': [
        'She will travel to London?', 
        'Will she travel to London?', 
        'She travels to London?', 
        'Does she travel to London?'
      ],
      'correct': 1,
      'explanation': '"Will she travel to London?" is the correct question form.',
      'difficulty': 2,
    },
    {
      'id': 134,
      'section': 'Planes a Futuro',
      'question': 'Complete: "They ___ not come to the party tomorrow."',
      'options': ['will', 'are going to', 'can', 'Both 1 and 2'],
      'correct': 3,
      'explanation': 'Both "will not" and "are not going to" are correct for negative future.',
      'difficulty': 2,
    },
    {
      'id': 135,
      'section': 'Planes a Futuro',
      'question': 'How do you say "Voy a estudiar inglés" in English?',
      'options': [
        'I go to study English', 
        'I am going to study English', 
        'I will study English', 
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'Both "I am going to study English" and "I will study English" are correct.',
      'difficulty': 2,
    },

    // === SECCIÓN 8: Hablar sobre Hobbies y Pasatiempos (5 preguntas) ===
    {
      'id': 136,
      'section': 'Hobbies',
      'question': 'How do you ask about someone\'s hobbies?',
      'options': [
        'What you like?', 
        'What are your hobbies?', 
        'What do you like to do?', 
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'Both "What are your hobbies?" and "What do you like to do?" are correct.',
      'difficulty': 1,
    },
    {
      'id': 137,
      'section': 'Hobbies',
      'question': 'Complete: "I like ___ books."',
      'options': ['read', 'to read', 'reading', 'Both 2 and 3'],
      'correct': 3,
      'explanation': 'Both "I like to read" and "I like reading" are correct.',
      'difficulty': 1,
    },
    {
      'id': 138,
      'section': 'Hobbies',
      'question': 'How do you say "Me gusta la música" in English?',
      'options': [
        'I like music', 
        'I like the music', 
        'I music like', 
        'I am music'
      ],
      'correct': 0,
      'explanation': '"I like music" is the correct translation.',
      'difficulty': 1,
    },
    {
      'id': 139,
      'section': 'Hobbies',
      'question': 'Which of these is a hobby?',
      'options': ['Playing guitar', 'Working', 'Sleeping', 'All could be hobbies'],
      'correct': 3,
      'explanation': 'All can be considered hobbies depending on context.',
      'difficulty': 1,
    },
    {
      'id': 140,
      'section': 'Hobbies',
      'question': 'Complete: "In my free time, I enjoy ___."',
      'options': ['cook', 'to cook', 'cooking', 'cooked'],
      'correct': 2,
      'explanation': 'After "enjoy", we use the -ing form: "enjoy cooking".',
      'difficulty': 2,
    },
  ],
},
    {
  'id': 2,
  'title': 'Book 2: BWES Level Two',
  'description': 'Comprehensive exam covering past tenses, modals, and more',
  'icon': '📗',
  'color': 0xFFD3BBA1, // Dorado
  'type': 'exam',
  'totalQuestions': 40,
  'passingScore': 70,
  'gradingScale': {
    '1-2': 'Ni siquiera lo estás intentando',
    '3-4': 'Reprobado',
    '5-6': 'No está tan mal, pero te falta por mejorar',
    '7-8': 'Bien',
    '9': 'Excelente',
    '10': '¡Perfecto!'
  },
  'exercises': [
    // === SECCIÓN 1: Pasado y Pasado progresivo (Usando Was y Were y sus negativos) - 6 preguntas ===
    {
      'id': 201,
      'section': 'Pasado y Pasado Progresivo',
      'question': 'Complete: "I ___ watching TV when the phone rang."',
      'options': ['was', 'were', 'is', 'are'],
      'correct': 0,
      'explanation': '"I was watching" is the correct past progressive form.',
      'difficulty': 2,
    },
    {
      'id': 202,
      'section': 'Pasado y Pasado Progresivo',
      'question': 'Complete: "They ___ playing football yesterday at 3 PM."',
      'options': ['was', 'were', 'is', 'are'],
      'correct': 1,
      'explanation': '"They were playing" is the correct past progressive form.',
      'difficulty': 2,
    },
    {
      'id': 203,
      'section': 'Pasado y Pasado Progresivo',
      'question': 'Choose the correct negative form: "She ___ at home yesterday."',
      'options': ['was not', 'were not', 'is not', 'are not'],
      'correct': 0,
      'explanation': '"She was not at home" is correct. Contraction: "She wasn\'t".',
      'difficulty': 2,
    },
    {
      'id': 204,
      'section': 'Pasado y Pasado Progresivo',
      'question': 'Complete: "We ___ sleeping when the alarm went off."',
      'options': ['was', 'were', 'was not', 'were not'],
      'correct': 1,
      'explanation': '"We were sleeping" is the correct past progressive form.',
      'difficulty': 2,
    },
    {
      'id': 205,
      'section': 'Pasado y Pasado Progresivo',
      'question': 'What is the contraction of "were not"?',
      'options': ['wasn\'t', 'weren\'t', 'aren\'t', 'isn\'t'],
      'correct': 1,
      'explanation': 'The contraction of "were not" is "weren\'t".',
      'difficulty': 2,
    },
    {
      'id': 206,
      'section': 'Pasado y Pasado Progresivo',
      'question': 'Complete: "He ___ at the party last night." (negative)',
      'options': ['wasn\'t', 'weren\'t', 'isn\'t', 'aren\'t'],
      'correct': 0,
      'explanation': '"He wasn\'t at the party" is the correct negative form.',
      'difficulty': 2,
    },

    // === SECCIÓN 2: El uso de Could y Couldn't (en pasado y presente) - 7 preguntas ===
    {
      'id': 207,
      'section': 'Could y Couldn\'t',
      'question': 'Complete: "When I was young, I ___ run very fast." (ability in past)',
      'options': ['can', 'could', 'will', 'would'],
      'correct': 1,
      'explanation': '"Could" is used to express ability in the past.',
      'difficulty': 2,
    },
    {
      'id': 208,
      'section': 'Could y Couldn\'t',
      'question': 'Complete: "I ___ hear you, please speak louder." (present ability negative)',
      'options': ['can\'t', 'couldn\'t', 'won\'t', 'wouldn\'t'],
      'correct': 0,
      'explanation': '"Can\'t" (cannot) is used for present inability.',
      'difficulty': 2,
    },
    {
      'id': 209,
      'section': 'Could y Couldn\'t',
      'question': 'Complete: "She ___ come to the party because she was sick." (past inability)',
      'options': ['can\'t', 'couldn\'t', 'won\'t', 'wouldn\'t'],
      'correct': 1,
      'explanation': '"Couldn\'t" (could not) is used for past inability.',
      'difficulty': 2,
    },
    {
      'id': 210,
      'section': 'Could y Couldn\'t',
      'question': 'Choose the correct form: "___ you help me with this problem?" (polite request)',
      'options': ['Can', 'Could', 'Will', 'Would'],
      'correct': 1,
      'explanation': '"Could" is often used for polite requests.',
      'difficulty': 2,
    },
    {
      'id': 211,
      'section': 'Could y Couldn\'t',
      'question': 'Complete: "I\'m sorry, I ___ attend the meeting yesterday."',
      'options': ['can\'t', 'couldn\'t', 'won\'t', 'wouldn\'t'],
      'correct': 1,
      'explanation': '"Couldn\'t" is correct for past inability.',
      'difficulty': 2,
    },
    {
      'id': 212,
      'section': 'Could y Couldn\'t',
      'question': 'What is the negative form of "could" in present?',
      'options': ['cannot', 'could not', 'can\'t', 'Both 2 and 3 are the same'],
      'correct': 3,
      'explanation': 'The negative form of "could" is "could not" (couldn\'t) for both past and present.',
      'difficulty': 2,
    },
    {
      'id': 213,
      'section': 'Could y Couldn\'t',
      'question': 'Complete: "He ___ swim when he was five years old." (ability)',
      'options': ['can', 'could', 'will', 'would'],
      'correct': 1,
      'explanation': '"Could" expresses past ability.',
      'difficulty': 2,
    },

    // === SECCIÓN 3: El uso de Would y Wouldn't (igual en pasado y presente) - 6 preguntas ===
    {
      'id': 214,
      'section': 'Would y Wouldn\'t',
      'question': 'Complete: "When I was a child, I ___ visit my grandmother every summer."',
      'options': ['will', 'would', 'can', 'could'],
      'correct': 1,
      'explanation': '"Would" is used for repeated past actions.',
      'difficulty': 2,
    },
    {
      'id': 215,
      'section': 'Would y Wouldn\'t',
      'question': 'Complete: "I ___ like a cup of coffee, please." (polite request)',
      'options': ['will', 'would', 'can', 'could'],
      'correct': 1,
      'explanation': '"I would like" is a polite way to ask for something.',
      'difficulty': 2,
    },
    {
      'id': 216,
      'section': 'Would y Wouldn\'t',
      'question': 'Choose the negative form: "He ___ help me even when I asked him."',
      'options': ['wouldn\'t', 'won\'t', 'can\'t', 'couldn\'t'],
      'correct': 0,
      'explanation': '"Wouldn\'t" (would not) expresses refusal in the past.',
      'difficulty': 2,
    },
    {
      'id': 217,
      'section': 'Would y Wouldn\'t',
      'question': 'Complete: "She promised she ___ be late again."',
      'options': ['will not', 'would not', 'can not', 'could not'],
      'correct': 1,
      'explanation': '"Would not" is used for future in the past.',
      'difficulty': 2,
    },
    {
      'id': 218,
      'section': 'Would y Wouldn\'t',
      'question': 'What is the contraction of "would not"?',
      'options': ['willn\'t', 'wouldn\'t', 'won\'t', 'couldn\'t'],
      'correct': 1,
      'explanation': 'The contraction of "would not" is "wouldn\'t".',
      'difficulty': 2,
    },
    {
      'id': 219,
      'section': 'Would y Wouldn\'t',
      'question': 'Complete: "___ you like to join us for dinner?" (invitation)',
      'options': ['Will', 'Would', 'Can', 'Could'],
      'correct': 1,
      'explanation': '"Would you like" is a polite way to invite someone.',
      'difficulty': 2,
    },

    // === SECCIÓN 4: Uso de Did, Didn't y su Auxiliar (igual en pasado y presente) - 8 preguntas ===
    {
      'id': 220,
      'section': 'Did y Didn\'t',
      'question': 'Complete: "___ you go to the party last night?"',
      'options': ['Did', 'Do', 'Does', 'Have'],
      'correct': 0,
      'explanation': '"Did" is the auxiliary verb for past simple questions.',
      'difficulty': 2,
    },
    {
      'id': 221,
      'section': 'Did y Didn\'t',
      'question': 'Complete: "She ___ like the movie." (negative)',
      'options': ['didn\'t', 'don\'t', 'doesn\'t', 'wasn\'t'],
      'correct': 0,
      'explanation': '"Didn\'t" (did not) is used for past simple negative.',
      'difficulty': 2,
    },
    {
      'id': 222,
      'section': 'Did y Didn\'t',
      'question': 'Choose the correct question: "___ he finish his homework?"',
      'options': ['Did', 'Does', 'Has', 'Is'],
      'correct': 0,
      'explanation': '"Did he finish" is correct for past simple question.',
      'difficulty': 2,
    },
    {
      'id': 223,
      'section': 'Did y Didn\'t',
      'question': 'Complete: "I ___ see her yesterday." (affirmative)',
      'options': ['did', 'saw', 'Both are correct', 'None'],
      'correct': 2,
      'explanation': 'Both "I did see her" (emphatic) and "I saw her" are correct.',
      'difficulty': 2,
    },
    {
      'id': 224,
      'section': 'Did y Didn\'t',
      'question': 'What is the correct negative? "They ___ arrive on time."',
      'options': ['didn\'t', 'don\'t', 'doesn\'t', 'weren\'t'],
      'correct': 0,
      'explanation': '"They didn\'t arrive" is the correct past negative.',
      'difficulty': 2,
    },
    {
      'id': 225,
      'section': 'Did y Didn\'t',
      'question': 'Complete: "Where ___ you go on vacation?"',
      'options': ['did', 'do', 'does', 'have'],
      'correct': 0,
      'explanation': '"Where did you go" is the correct past question form.',
      'difficulty': 2,
    },
    {
      'id': 226,
      'section': 'Did y Didn\'t',
      'question': 'Complete: "He ___ call me back." (negative)',
      'options': ['didn\'t', 'don\'t', 'doesn\'t', 'hasn\'t'],
      'correct': 0,
      'explanation': '"He didn\'t call" is correct past negative.',
      'difficulty': 2,
    },
    {
      'id': 227,
      'section': 'Did y Didn\'t',
      'question': 'Choose the correct auxiliary for past simple:',
      'options': ['do/does', 'did', 'have/has', 'am/is/are'],
      'correct': 1,
      'explanation': '"Did" is the auxiliary verb for past simple in questions and negatives.',
      'difficulty': 2,
    },

    // === SECCIÓN 5: Como hacer preguntas indirectas y comunicar lo que no queremos hacer - 6 preguntas ===
    {
      'id': 228,
      'section': 'Preguntas Indirectas',
      'question': 'Complete: "Could you tell me where ___?" (indirect question)',
      'options': ['is the station', 'the station is', 'is the station?', 'the station is?'],
      'correct': 1,
      'explanation': 'Indirect questions use statement word order: "where the station is".',
      'difficulty': 3,
    },
    {
      'id': 229,
      'section': 'Preguntas Indirectas',
      'question': 'Choose the correct indirect question: "Do you know ___?"',
      'options': ['what time is it', 'what time it is', 'what time is it?', 'what time it is?'],
      'correct': 1,
      'explanation': '"Do you know what time it is" (no question mark in the middle).',
      'difficulty': 3,
    },
    {
      'id': 230,
      'section': 'Preguntas Indirectas',
      'question': 'Complete: "I wonder ___ coming to the party."',
      'options': ['if she is', 'is she', 'if is she', 'she is'],
      'correct': 0,
      'explanation': '"I wonder if she is coming" is a correct indirect question.',
      'difficulty': 3,
    },
    {
      'id': 231,
      'section': 'Preguntas Indirectas',
      'question': 'How do you say "No quiero hacer eso" in English?',
      'options': [
        'I don\'t want to do that',
        'I want not to do that',
        'I no want to do that',
        'I don\'t want do that'
      ],
      'correct': 0,
      'explanation': '"I don\'t want to do that" is the correct translation.',
      'difficulty': 2,
    },
    {
      'id': 232,
      'section': 'Preguntas Indirectas',
      'question': 'Complete: "She said she ___ go to the meeting." (no quería ir)',
      'options': ['didn\'t want to', 'don\'t want to', 'doesn\'t want to', 'want not to'],
      'correct': 0,
      'explanation': '"She didn\'t want to go" expresses past unwillingness.',
      'difficulty': 2,
    },
    {
      'id': 233,
      'section': 'Preguntas Indirectas',
      'question': 'Choose the correct indirect question: "Can you tell me ___?"',
      'options': ['when does the train leave', 'when the train leaves', 'when leaves the train', 'when the train does leave'],
      'correct': 1,
      'explanation': 'Indirect question: "when the train leaves" (subject + verb).',
      'difficulty': 3,
    },

    // === SECCIÓN 6: El uso de Has y Have (Hablar sobre obligaciones y una pregunta sobre como hablar por telefono) - 5 preguntas ===
    {
      'id': 234,
      'section': 'Has y Have',
      'question': 'Complete: "I ___ to study for the exam." (obligation)',
      'options': ['have', 'has', 'must', 'Both 1 and 2'],
      'correct': 0,
      'explanation': '"I have to study" expresses obligation.',
      'difficulty': 2,
    },
    {
      'id': 235,
      'section': 'Has y Have',
      'question': 'Complete: "She ___ to work tomorrow." (obligation)',
      'options': ['have', 'has', 'must', 'Both 2 and 3'],
      'correct': 3,
      'explanation': 'Both "She has to work" and "She must work" express obligation.',
      'difficulty': 2,
    },
    {
      'id': 236,
      'section': 'Has y Have',
      'question': 'Choose the negative form: "We ___ to go if we don\'t want to."',
      'options': ['don\'t have', 'doesn\'t have', 'haven\'t', 'hasn\'t'],
      'correct': 0,
      'explanation': '"We don\'t have to go" means no obligation.',
      'difficulty': 2,
    },
    {
      'id': 237,
      'section': 'Has y Have',
      'question': 'Complete: "He ___ a new car." (possession)',
      'options': ['have', 'has', 'is', 'are'],
      'correct': 1,
      'explanation': '"He has a new car" expresses possession.',
      'difficulty': 2,
    },
    {
      'id': 238,
      'section': 'Has y Have',
      'question': 'How do you ask to speak to someone on the phone?',
      'options': [
        'I want to speak with John',
        'Can I speak to John, please?',
        'Give me John',
        'John please'
      ],
      'correct': 1,
      'explanation': '"Can I speak to John, please?" is the polite way to ask on the phone.',
      'difficulty': 1,
    },

    // === SECCIÓN 7: Como pedir opiniones a otras personas - 2 preguntas ===
    {
      'id': 239,
      'section': 'Pedir Opiniones',
      'question': 'How do you ask for someone\'s opinion?',
      'options': [
        'What do you think?',
        'What is your opinion?',
        'How do you feel about this?',
        'All are correct'
      ],
      'correct': 3,
      'explanation': 'All these phrases are correct ways to ask for an opinion.',
      'difficulty': 2,
    },
    {
      'id': 240,
      'section': 'Pedir Opiniones',
      'question': 'Complete: "___ you think this is a good idea?"',
      'options': ['Are', 'Do', 'Does', 'Have'],
      'correct': 1,
      'explanation': '"Do you think" is the correct way to ask for an opinion.',
      'difficulty': 2,
    },
  ],
},
    {
  'id': 3,
  'title': 'Book 3: BWES Level Three',
  'description': 'Comprehensive exam covering locations, habits, frequency, and more',
  'icon': '📙',
  'color': 0xFFC70808, // Rojo
  'type': 'exam',
  'totalQuestions': 40,
  'passingScore': 70,
  'gradingScale': {
    '1-2': 'Ni siquiera lo estás intentando',
    '3-4': 'Reprobado',
    '5-6': 'No está tan mal, pero te falta por mejorar',
    '7-8': 'Bien',
    '9': 'Excelente',
    '10': '¡Perfecto!'
  },
  'exercises': [
    // === SECCIÓN 1: Preguntar sobre lugares (con uso del There is/There are) - 5 preguntas ===
    {
      'id': 301,
      'section': 'Preguntar sobre lugares',
      'question': 'Complete: "___ a bank near here?"',
      'options': ['Is there', 'Are there', 'There is', 'There are'],
      'correct': 0,
      'explanation': '"Is there" is used to ask about the existence of a singular noun.',
      'difficulty': 2,
    },
    {
      'id': 302,
      'section': 'Preguntar sobre lugares',
      'question': 'Complete: "___ any restaurants in this area?"',
      'options': ['Is there', 'Are there', 'There is', 'There are'],
      'correct': 1,
      'explanation': '"Are there" is used to ask about the existence of plural nouns.',
      'difficulty': 2,
    },
    {
      'id': 303,
      'section': 'Preguntar sobre lugares',
      'question': 'Choose the correct affirmative: "___ a supermarket on Main Street."',
      'options': ['There is', 'There are', 'Is there', 'Are there'],
      'correct': 0,
      'explanation': '"There is" is used for singular nouns in affirmative statements.',
      'difficulty': 2,
    },
    {
      'id': 304,
      'section': 'Preguntar sobre lugares',
      'question': 'Complete: "___ two pharmacies in this neighborhood."',
      'options': ['There is', 'There are', 'Is there', 'Are there'],
      'correct': 1,
      'explanation': '"There are" is used for plural nouns in affirmative statements.',
      'difficulty': 2,
    },
    {
      'id': 305,
      'section': 'Preguntar sobre lugares',
      'question': 'How do you say "¿Hay un hospital cerca?" in English?',
      'options': [
        'Is there a hospital near?',
        'There is a hospital near?',
        'Are there a hospital near?',
        'Hospital is near?'
      ],
      'correct': 0,
      'explanation': '"Is there a hospital near?" is the correct question form.',
      'difficulty': 2,
    },

    // === SECCIÓN 2: Preguntar como llegar a un lugar (uso de Get to/Get there) - 5 preguntas ===
    {
      'id': 306,
      'section': 'Cómo llegar',
      'question': 'Complete: "How do I ___ the train station?"',
      'options': ['get to', 'get there', 'arrive to', 'reach to'],
      'correct': 0,
      'explanation': '"Get to" is used when mentioning the destination.',
      'difficulty': 2,
    },
    {
      'id': 307,
      'section': 'Cómo llegar',
      'question': 'Complete: "The museum is far. How do I ___?"',
      'options': ['get to', 'get there', 'arrive to', 'reach to'],
      'correct': 1,
      'explanation': '"Get there" is used without mentioning the destination again.',
      'difficulty': 2,
    },
    {
      'id': 308,
      'section': 'Cómo llegar',
      'question': 'Choose the correct option: "Can you tell me how to ___ the airport?"',
      'options': ['get to', 'get there', 'arrive', 'reach'],
      'correct': 0,
      'explanation': '"Get to the airport" is correct when the destination is specified.',
      'difficulty': 2,
    },
    {
      'id': 309,
      'section': 'Cómo llegar',
      'question': 'Complete: "I need to ___ . Is it far?"',
      'options': ['get to', 'get there', 'arrive to', 'reach to'],
      'correct': 1,
      'explanation': '"Get there" is used when the destination is understood from context.',
      'difficulty': 2,
    },
    {
      'id': 310,
      'section': 'Cómo llegar',
      'question': 'How do you say "¿Cómo llego al centro?" in English?',
      'options': [
        'How I get to downtown?',
        'How do I get to downtown?',
        'How get I to downtown?',
        'How do I get there downtown?'
      ],
      'correct': 1,
      'explanation': '"How do I get to downtown?" is the correct question form.',
      'difficulty': 2,
    },

    // === SECCIÓN 3: Hablar de lo que acostumbramos a hacer (uso de Used to/Didn't Use to) - 5 preguntas ===
    {
      'id': 311,
      'section': 'Used to',
      'question': 'Complete: "I ___ play football when I was young." (acostumbraba)',
      'options': ['used to', 'use to', 'was used to', 'got used to'],
      'correct': 0,
      'explanation': '"Used to" expresses past habits or states.',
      'difficulty': 2,
    },
    {
      'id': 312,
      'section': 'Used to',
      'question': 'Complete: "She ___ live in London, but now she lives in Paris."',
      'options': ['used to', 'use to', 'was used to', 'did used to'],
      'correct': 0,
      'explanation': '"Used to" indicates a past habit that is no longer true.',
      'difficulty': 2,
    },
    {
      'id': 313,
      'section': 'Used to',
      'question': 'Choose the negative form: "I ___ smoke, but I quit last year."',
      'options': ['didn\'t used to', 'didn\'t use to', 'used not to', 'Both 2 and 3'],
      'correct': 3,
      'explanation': 'Both "didn\'t use to" and "used not to" are correct negative forms.',
      'difficulty': 3,
    },
    {
      'id': 314,
      'section': 'Used to',
      'question': 'Complete: "They ___ be friends, but now they don\'t talk."',
      'options': ['used to', 'use to', 'did use to', 'were used to'],
      'correct': 0,
      'explanation': '"Used to" expresses a past state that is no longer true.',
      'difficulty': 2,
    },
    {
      'id': 315,
      'section': 'Used to',
      'question': 'What is the question form of "used to"?',
      'options': [
        'Did you used to...?',
        'Did you use to...?',
        'Used you to...?',
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'Both "Did you use to..." and "Used you to..." are correct question forms.',
      'difficulty': 3,
    },

    // === SECCIÓN 4: Como comunicar algo que hacíamos pero que actualmente ya no hacemos (uso de Still en negativo y positivo + pronombres) - 5 preguntas ===
    {
      'id': 316,
      'section': 'Still',
      'question': 'Complete: "I ___ live in the same house." (todavía)',
      'options': ['still', 'yet', 'already', 'anymore'],
      'correct': 0,
      'explanation': '"Still" indicates that a situation continues to the present.',
      'difficulty': 2,
    },
    {
      'id': 317,
      'section': 'Still',
      'question': 'Complete: "She ___ doesn\'t understand the lesson." (todavía no)',
      'options': ['still', 'yet', 'already', 'anymore'],
      'correct': 0,
      'explanation': '"Still" with negatives indicates something hasn\'t changed.',
      'difficulty': 2,
    },
    {
      'id': 318,
      'section': 'Still',
      'question': 'Choose the correct word order: "___?"',
      'options': [
        'Are you still working there?',
        'Still are you working there?',
        'You are still working there?',
        'Are still you working there?'
      ],
      'correct': 0,
      'explanation': '"Still" goes after the verb "to be" in questions: "Are you still working?"',
      'difficulty': 2,
    },
    {
      'id': 319,
      'section': 'Still',
      'question': 'Complete: "I don\'t live there ___." (ya no)',
      'options': ['still', 'yet', 'already', 'anymore'],
      'correct': 3,
      'explanation': '"Anymore" is used with negatives to indicate something has stopped.',
      'difficulty': 2,
    },
    {
      'id': 320,
      'section': 'Still',
      'question': 'Complete: "He ___ hasn\'t arrived." (todavía no)',
      'options': ['still', 'yet', 'already', 'anymore'],
      'correct': 0,
      'explanation': '"Still" with negatives emphasizes that something hasn\'t happened.',
      'difficulty': 2,
    },

    // === SECCIÓN 5: El uso del presente progresivo como futuro - 6 preguntas ===
    {
      'id': 321,
      'section': 'Presente Progresivo como futuro',
      'question': 'Complete: "I ___ my friends tomorrow evening." (plan)',
      'options': ['am meeting', 'will meet', 'meet', 'Both 1 and 2'],
      'correct': 3,
      'explanation': 'Both present progressive and "will" can express future plans.',
      'difficulty': 2,
    },
    {
      'id': 322,
      'section': 'Presente Progresivo como futuro',
      'question': 'Complete: "They ___ to the beach this weekend." (plan)',
      'options': ['are going', 'will go', 'go', 'Both 1 and 2'],
      'correct': 3,
      'explanation': 'Both "are going" and "will go" are correct for future plans.',
      'difficulty': 2,
    },
    {
      'id': 323,
      'section': 'Presente Progresivo como futuro',
      'question': 'Choose the correct sentence for a fixed future arrangement:',
      'options': [
        'I see the doctor tomorrow',
        'I am seeing the doctor tomorrow',
        'I will see the doctor tomorrow',
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'Both present progressive and "will" can express fixed arrangements.',
      'difficulty': 2,
    },
    {
      'id': 324,
      'section': 'Presente Progresivo como futuro',
      'question': 'Complete: "What ___ this weekend?"',
      'options': ['are you doing', 'do you do', 'you are doing', 'will you do'],
      'correct': 0,
      'explanation': '"What are you doing this weekend?" is a common way to ask about plans.',
      'difficulty': 2,
    },
    {
      'id': 325,
      'section': 'Presente Progresivo como futuro',
      'question': 'Complete: "She ___ a party next Saturday." (plan)',
      'options': ['is having', 'has', 'will have', 'Both 1 and 3'],
      'correct': 3,
      'explanation': 'Both "is having" and "will have" can express future plans.',
      'difficulty': 2,
    },
    {
      'id': 326,
      'section': 'Presente Progresivo como futuro',
      'question': 'How do you say "Voy a viajar a Londres la próxima semana" in English?',
      'options': [
        'I travel to London next week',
        'I am traveling to London next week',
        'I will travel to London next week',
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'Both present progressive and "will" can express future travel plans.',
      'difficulty': 2,
    },

    // === SECCIÓN 6: El uso adecuado de "Look like" - 4 preguntas ===
    {
      'id': 327,
      'section': 'Look like',
      'question': 'Complete: "What ___?" (physical appearance)',
      'options': ['does she look like', 'is she look like', 'she looks like', 'does she look'],
      'correct': 0,
      'explanation': '"What does she look like?" asks about physical appearance.',
      'difficulty': 2,
    },
    {
      'id': 328,
      'section': 'Look like',
      'question': 'Complete: "He ___ his father." (se parece a)',
      'options': ['looks like', 'look like', 'is like', 'is looking like'],
      'correct': 0,
      'explanation': '"He looks like his father" means he resembles his father.',
      'difficulty': 2,
    },
    {
      'id': 329,
      'section': 'Look like',
      'question': 'Choose the correct question for resemblance:',
      'options': [
        'Who does she look like?',
        'Who is she look like?',
        'Who she looks like?',
        'Who does she look?'
      ],
      'correct': 0,
      'explanation': '"Who does she look like?" asks about resemblance to someone.',
      'difficulty': 2,
    },
    {
      'id': 330,
      'section': 'Look like',
      'question': 'Complete: "It ___ rain today." (parece que va a llover)',
      'options': ['looks like', 'look like', 'is looking like', 'is like'],
      'correct': 0,
      'explanation': '"It looks like rain" or "It looks like it\'s going to rain" expresses probability.',
      'difficulty': 2,
    },

    // === SECCIÓN 7: Hablar de actividades y de la frecuencia (Always, Usually, Often, Sometimes, Rarely, Seldom, Never) - 7 preguntas ===
    {
      'id': 331,
      'section': 'Frecuencia',
      'question': 'Complete: "I ___ get up at 7 AM." (100% of the time)',
      'options': ['always', 'usually', 'often', 'sometimes'],
      'correct': 0,
      'explanation': '"Always" means 100% of the time.',
      'difficulty': 1,
    },
    {
      'id': 332,
      'section': 'Frecuencia',
      'question': 'Complete: "She ___ eats breakfast, about 80% of the time."',
      'options': ['always', 'usually', 'often', 'sometimes'],
      'correct': 1,
      'explanation': '"Usually" means most of the time (around 80-90%).',
      'difficulty': 1,
    },
    {
      'id': 333,
      'section': 'Frecuencia',
      'question': 'Complete: "They ___ go to the cinema, maybe once a month."',
      'options': ['always', 'usually', 'often', 'sometimes'],
      'correct': 3,
      'explanation': '"Sometimes" means occasionally (around 30-40%).',
      'difficulty': 1,
    },
    {
      'id': 334,
      'section': 'Frecuencia',
      'question': 'Complete: "I ___ eat fast food, maybe once or twice a year."',
      'options': ['sometimes', 'often', 'rarely', 'usually'],
      'correct': 2,
      'explanation': '"Rarely" means not often, almost never.',
      'difficulty': 1,
    },
    {
      'id': 335,
      'section': 'Frecuencia',
      'question': 'Complete: "He ___ smokes; he quit years ago."',
      'options': ['always', 'sometimes', 'often', 'never'],
      'correct': 3,
      'explanation': '"Never" means 0% of the time.',
      'difficulty': 1,
    },
    {
      'id': 336,
      'section': 'Frecuencia',
      'question': 'What is the meaning of "seldom"?',
      'options': ['Always', 'Sometimes', 'Rarely', 'Never'],
      'correct': 2,
      'explanation': '"Seldom" means rarely, not often.',
      'difficulty': 2,
    },
    {
      'id': 337,
      'section': 'Frecuencia',
      'question': 'Complete: "We ___ go to the beach in winter." (casi nunca)',
      'options': ['often', 'usually', 'rarely', 'sometimes'],
      'correct': 2,
      'explanation': '"Rarely" means almost never, not often.',
      'difficulty': 1,
    },

    // === SECCIÓN 8: Hablar de acciones que se iban realizando pero que no se realizaron (uso de Going to y su negativo) - 3 preguntas ===
    {
      'id': 338,
      'section': 'Going to (no realizado)',
      'question': 'Complete: "I ___ call you, but I forgot." (iba a llamar)',
      'options': ['was going to', 'were going to', 'am going to', 'is going to'],
      'correct': 0,
      'explanation': '"Was going to" expresses a past intention that didn\'t happen.',
      'difficulty': 3,
    },
    {
      'id': 339,
      'section': 'Going to (no realizado)',
      'question': 'Complete: "They ___ buy a house, but they changed their minds."',
      'options': ['was going to', 'were going to', 'are going to', 'is going to'],
      'correct': 1,
      'explanation': '"Were going to" expresses a past intention (plural) that didn\'t happen.',
      'difficulty': 3,
    },
    {
      'id': 340,
      'section': 'Going to (no realizado)',
      'question': 'Complete: "She ___ study medicine, but she became an engineer instead."',
      'options': ['was going to', 'were going to', 'is going to', 'wasn\'t going to'],
      'correct': 0,
      'explanation': '"Was going to" indicates a past plan that was not realized.',
      'difficulty': 3,
    },
  ],
},
   {
  'id': 4,
  'title': 'Book 4: BWES Level Four',
  'description': 'Comprehensive exam covering Whose, Must, Might, Present Perfect, and more',
  'icon': '📒',
  'color': 0xFF2E7D32, // Verde oscuro
  'type': 'exam',
  'totalQuestions': 40,
  'passingScore': 70,
  'gradingScale': {
    '1-2': 'Ni siquiera lo estás intentando',
    '3-4': 'Reprobado',
    '5-6': 'No está tan mal, pero te falta por mejorar',
    '7-8': 'Bien',
    '9': 'Excelente',
    '10': '¡Perfecto!'
  },
  'exercises': [
    // === SECCIÓN 1: Uso de Whose (en Singular y Plural) - 5 preguntas ===
    {
      'id': 401,
      'section': 'Whose',
      'question': 'Complete: "___ book is this?" (singular)',
      'options': ['Who', 'Whose', 'Who\'s', 'Whom'],
      'correct': 1,
      'explanation': '"Whose" is used to ask about possession.',
      'difficulty': 2,
    },
    {
      'id': 402,
      'section': 'Whose',
      'question': 'Complete: "___ car are those?" (plural)',
      'options': ['Who', 'Whose', 'Who\'s', 'Whom'],
      'correct': 1,
      'explanation': '"Whose" is used for both singular and plural when asking about possession.',
      'difficulty': 2,
    },
    {
      'id': 403,
      'section': 'Whose',
      'question': 'Choose the correct question: "___ keys are these?"',
      'options': ['Who', 'Whose', 'Who\'s', 'Whom'],
      'correct': 1,
      'explanation': '"Whose keys are these?" asks about the owner of the keys.',
      'difficulty': 2,
    },
    {
      'id': 404,
      'section': 'Whose',
      'question': 'Complete: "I know ___ bag this is."',
      'options': ['who', 'whose', 'who\'s', 'whom'],
      'correct': 1,
      'explanation': '"Whose" is used in statements to indicate possession.',
      'difficulty': 2,
    },
    {
      'id': 405,
      'section': 'Whose',
      'question': 'What is the difference between "Whose" and "Who\'s"?',
      'options': [
        'Whose = possession, Who\'s = who is',
        'Whose = who is, Who\'s = possession',
        'They mean the same',
        'Whose is plural, Who\'s is singular'
      ],
      'correct': 0,
      'explanation': '"Whose" indicates possession, while "Who\'s" is a contraction of "who is".',
      'difficulty': 2,
    },

    // === SECCIÓN 2: Uso de Must (Must not, Mustn't) - 5 preguntas ===
    {
      'id': 406,
      'section': 'Must',
      'question': 'Complete: "You ___ wear a seatbelt in the car." (obligation)',
      'options': ['must', 'can', 'might', 'should'],
      'correct': 0,
      'explanation': '"Must" expresses a strong obligation or necessity.',
      'difficulty': 2,
    },
    {
      'id': 407,
      'section': 'Must',
      'question': 'Complete: "You ___ smoke in the hospital." (prohibition)',
      'options': ['must not', 'don\'t have to', 'needn\'t', 'can\'t'],
      'correct': 0,
      'explanation': '"Must not" (mustn\'t) expresses prohibition.',
      'difficulty': 2,
    },
    {
      'id': 408,
      'section': 'Must',
      'question': 'What is the contraction of "must not"?',
      'options': ['mustn\'t', 'must\'t', 'mustnt', 'don\'t must'],
      'correct': 0,
      'explanation': 'The contraction of "must not" is "mustn\'t".',
      'difficulty': 2,
    },
    {
      'id': 409,
      'section': 'Must',
      'question': 'Choose the correct meaning: "You mustn\'t be late."',
      'options': [
        'It\'s not necessary to be late',
        'It\'s prohibited to be late',
        'It\'s possible to be late',
        'You can be late if you want'
      ],
      'correct': 1,
      'explanation': '"Mustn\'t" expresses prohibition: it is not allowed to be late.',
      'difficulty': 2,
    },
    {
      'id': 410,
      'section': 'Must',
      'question': 'Complete: "I ___ finish this project today. It\'s urgent!"',
      'options': ['must', 'mustn\'t', 'don\'t have to', 'might'],
      'correct': 0,
      'explanation': '"Must" expresses urgency and strong necessity.',
      'difficulty': 2,
    },

    // === SECCIÓN 3: Uso correcto de Might - 5 preguntas ===
    {
      'id': 411,
      'section': 'Might',
      'question': 'Complete: "I ___ go to the party, but I\'m not sure." (possibility)',
      'options': ['must', 'might', 'will', 'have to'],
      'correct': 1,
      'explanation': '"Might" expresses a possibility or uncertainty.',
      'difficulty': 2,
    },
    {
      'id': 412,
      'section': 'Might',
      'question': 'What is the difference between "may" and "might"?',
      'options': [
        'May is more certain than might',
        'Might is more certain than may',
        'They are exactly the same',
        'May is past, might is present'
      ],
      'correct': 0,
      'explanation': '"May" suggests a higher probability than "might".',
      'difficulty': 3,
    },
    {
      'id': 413,
      'section': 'Might',
      'question': 'Complete: "She ___ come to the meeting, but she has a doctor\'s appointment."',
      'options': ['might not', 'must not', 'don\'t have to', 'can\'t'],
      'correct': 0,
      'explanation': '"Might not" expresses the possibility that something will not happen.',
      'difficulty': 2,
    },
    {
      'id': 414,
      'section': 'Might',
      'question': 'Choose the correct sentence expressing possibility:',
      'options': [
        'It might rain later',
        'It must rain later',
        'It will rain later',
        'It has to rain later'
      ],
      'correct': 0,
      'explanation': '"It might rain" expresses possibility, not certainty.',
      'difficulty': 2,
    },
    {
      'id': 415,
      'section': 'Might',
      'question': 'Complete: "I ___ be able to help you, but I need to check my schedule first."',
      'options': ['must', 'might', 'have to', 'will'],
      'correct': 1,
      'explanation': '"Might" expresses uncertainty about future ability.',
      'difficulty': 2,
    },

    // === SECCIÓN 4: Presente perfecto (uso de Has, Have y negativos) - 5 preguntas ===
    {
      'id': 416,
      'section': 'Presente Perfecto',
      'question': 'Complete: "I ___ visited Paris several times."',
      'options': ['have', 'has', 'had', 'am'],
      'correct': 0,
      'explanation': '"Have" is used with I, you, we, they in present perfect.',
      'difficulty': 2,
    },
    {
      'id': 417,
      'section': 'Presente Perfecto',
      'question': 'Complete: "She ___ finished her homework already."',
      'options': ['have', 'has', 'had', 'is'],
      'correct': 1,
      'explanation': '"Has" is used with he, she, it in present perfect.',
      'difficulty': 2,
    },
    {
      'id': 418,
      'section': 'Presente Perfecto',
      'question': 'Choose the negative form: "They ___ seen that movie."',
      'options': ['haven\'t', 'hasn\'t', 'didn\'t', 'don\'t'],
      'correct': 0,
      'explanation': '"Haven\'t" (have not) is the negative form for they.',
      'difficulty': 2,
    },
    {
      'id': 419,
      'section': 'Presente Perfecto',
      'question': 'Complete: "He ___ eaten breakfast yet." (negative)',
      'options': ['haven\'t', 'hasn\'t', 'didn\'t', 'doesn\'t'],
      'correct': 1,
      'explanation': '"Hasn\'t" (has not) is the negative form for he.',
      'difficulty': 2,
    },
    {
      'id': 420,
      'section': 'Presente Perfecto',
      'question': 'What is the correct question form? "___ you ever tried sushi?"',
      'options': ['Have', 'Has', 'Did', 'Do'],
      'correct': 0,
      'explanation': '"Have you ever..." is the correct present perfect question form.',
      'difficulty': 2,
    },

    // === SECCIÓN 5: Have you ever been to mexico (Uso de Has/Have) - 5 preguntas ===
    {
      'id': 421,
      'section': 'Have you ever',
      'question': 'Complete: "___ you ever been to Mexico?"',
      'options': ['Have', 'Has', 'Did', 'Were'],
      'correct': 0,
      'explanation': '"Have you ever" is used to ask about life experiences.',
      'difficulty': 2,
    },
    {
      'id': 422,
      'section': 'Have you ever',
      'question': 'Complete: "___ she ever tried Thai food?"',
      'options': ['Have', 'Has', 'Did', 'Was'],
      'correct': 1,
      'explanation': '"Has she ever" is correct for third person singular.',
      'difficulty': 2,
    },
    {
      'id': 423,
      'section': 'Have you ever',
      'question': 'Choose the correct response: "Have you ever seen a ghost?"',
      'options': [
        'Yes, I have',
        'Yes, I did',
        'Yes, I was',
        'Yes, I am'
      ],
      'correct': 0,
      'explanation': 'Short answers in present perfect use "have/has": "Yes, I have."',
      'difficulty': 2,
    },
    {
      'id': 424,
      'section': 'Have you ever',
      'question': 'Complete: "I ___ never been to Asia."',
      'options': ['have', 'has', 'had', 'was'],
      'correct': 0,
      'explanation': '"I have never been" is the correct present perfect form.',
      'difficulty': 2,
    },
    {
      'id': 425,
      'section': 'Have you ever',
      'question': 'What does "Have you ever..." ask about?',
      'options': [
        'Past habits',
        'Life experiences at any time',
        'Future plans',
        'Present actions'
      ],
      'correct': 1,
      'explanation': '"Have you ever..." asks about life experiences at any time up to now.',
      'difficulty': 2,
    },

    // === SECCIÓN 6: Uso correcto de Would/Wouldn't - 5 preguntas ===
    {
      'id': 426,
      'section': 'Would/Wouldn\'t',
      'question': 'Complete: "I ___ like a cup of tea, please." (polite request)',
      'options': ['would', 'will', 'can', 'could'],
      'correct': 0,
      'explanation': '"I would like" is a polite way to express desire.',
      'difficulty': 2,
    },
    {
      'id': 427,
      'section': 'Would/Wouldn\'t',
      'question': 'Complete: "When I was a child, I ___ play outside every day." (past habit)',
      'options': ['would', 'will', 'can', 'could'],
      'correct': 0,
      'explanation': '"Would" can express past habits, similar to "used to".',
      'difficulty': 2,
    },
    {
      'id': 428,
      'section': 'Would/Wouldn\'t',
      'question': 'Choose the negative: "He ___ listen to my advice." (refusal in past)',
      'options': ['wouldn\'t', 'won\'t', 'can\'t', 'couldn\'t'],
      'correct': 0,
      'explanation': '"Wouldn\'t" (would not) expresses refusal in the past.',
      'difficulty': 2,
    },
    {
      'id': 429,
      'section': 'Would/Wouldn\'t',
      'question': 'Complete: "If I had more time, I ___ travel more." (hypothetical)',
      'options': ['would', 'will', 'can', 'could'],
      'correct': 0,
      'explanation': '"Would" is used in hypothetical or conditional situations.',
      'difficulty': 2,
    },
    {
      'id': 430,
      'section': 'Would/Wouldn\'t',
      'question': 'What is the contraction of "would not"?',
      'options': ['wouldn\'t', 'won\'t', 'can\'t', 'couldn\'t'],
      'correct': 0,
      'explanation': 'The contraction of "would not" is "wouldn\'t".',
      'difficulty': 2,
    },

    // === SECCIÓN 7: Going Sight Seeing (uso de voz pasiva) - 5 preguntas ===
    {
      'id': 431,
      'section': 'Voz Pasiva',
      'question': 'Complete: "The museum ___ visited by thousands of tourists every year."',
      'options': ['is', 'are', 'was', 'were'],
      'correct': 0,
      'explanation': 'Passive voice: "is visited" (present simple passive).',
      'difficulty': 3,
    },
    {
      'id': 432,
      'section': 'Voz Pasiva',
      'question': 'Choose the passive form: "They built the pyramid in 1300."',
      'options': [
        'The pyramid built in 1300',
        'The pyramid was built in 1300',
        'The pyramid is built in 1300',
        'The pyramid were built in 1300'
      ],
      'correct': 1,
      'explanation': 'Passive voice: "was built" (past simple passive).',
      'difficulty': 3,
    },
    {
      'id': 433,
      'section': 'Voz Pasiva',
      'question': 'Complete: "The tickets ___ sold online." (present passive)',
      'options': ['are', 'is', 'were', 'was'],
      'correct': 0,
      'explanation': '"are sold" (present simple passive, plural subject).',
      'difficulty': 3,
    },
    {
      'id': 434,
      'section': 'Voz Pasiva',
      'question': 'How do you say "Se habla inglés" in English?',
      'options': [
        'English is spoken',
        'English speaks',
        'It speaks English',
        'English speak'
      ],
      'correct': 0,
      'explanation': '"English is spoken" is the correct passive form.',
      'difficulty': 3,
    },
    {
      'id': 435,
      'section': 'Voz Pasiva',
      'question': 'Complete: "The Colosseum ___ built by the Romans."',
      'options': ['was', 'were', 'is', 'are'],
      'correct': 0,
      'explanation': '"was built" (past simple passive, singular subject).',
      'difficulty': 3,
    },

    // === SECCIÓN 8: What time is it? - 5 preguntas ===
    {
      'id': 436,
      'section': 'What time is it?',
      'question': 'What time is it? (3:00)',
      'options': ['It\'s three o\'clock', 'It\'s three hours', 'It\'s three', 'It\'s hour three'],
      'correct': 0,
      'explanation': 'For exact hours, we say "It\'s three o\'clock".',
      'difficulty': 1,
    },
    {
      'id': 437,
      'section': 'What time is it?',
      'question': 'What time is it? (3:15)',
      'options': ['It\'s three fifteen', 'It\'s quarter past three', 'Both are correct', 'It\'s three and fifteen'],
      'correct': 2,
      'explanation': 'Both "three fifteen" and "quarter past three" are correct.',
      'difficulty': 1,
    },
    {
      'id': 438,
      'section': 'What time is it?',
      'question': 'What time is it? (3:30)',
      'options': ['It\'s three thirty', 'It\'s half past three', 'Both are correct', 'It\'s thirty past three'],
      'correct': 2,
      'explanation': 'Both "three thirty" and "half past three" are correct.',
      'difficulty': 1,
    },
    {
      'id': 439,
      'section': 'What time is it?',
      'question': 'What time is it? (3:45)',
      'options': [
        'It\'s three forty-five',
        'It\'s quarter to four',
        'Both are correct',
        'It\'s forty-five past three'
      ],
      'correct': 2,
      'explanation': 'Both "three forty-five" and "quarter to four" are correct.',
      'difficulty': 1,
    },
    {
      'id': 440,
      'section': 'What time is it?',
      'question': 'How do you say "Son las 12:00" in English?',
      'options': [
        'It\'s twelve o\'clock',
        'It\'s noon / midnight',
        'Both are correct',
        'It\'s twelve hours'
      ],
      'correct': 2,
      'explanation': 'At 12:00, we can say "twelve o\'clock", "noon", or "midnight".',
      'difficulty': 1,
    },
  ],
},
    {
  'id': 5,
  'title': 'Book 5: BWES Level Five',
  'description': 'Complete review of all topics from Books 1-4',
  'icon': '📕',
  'color': 0xFF6A1B9A, // Púrpura
  'type': 'exam',
  'totalQuestions': 40,
  'passingScore': 70,
  'gradingScale': {
    '1-2': 'Ni siquiera lo estás intentando',
    '3-4': 'Reprobado',
    '5-6': 'No está tan mal, pero te falta por mejorar',
    '7-8': 'Bien',
    '9': 'Excelente',
    '10': '¡Perfecto!'
  },
  'exercises': [
    // === SECCIÓN 1: Lectura con pronombres (I, You, He, She, It, We, You, They) - 7 preguntas de opción múltiple ===
    // Texto de lectura
    {
      'id': 501,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text and answer: "Maria is a student. ___ studies at the university."',
      'options': ['I', 'You', 'She', 'He'],
      'correct': 2,
      'explanation': '"She" is the correct pronoun for Maria (female).',
      'difficulty': 1,
    },
    {
      'id': 502,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text: "John and I are friends. ___ go to the gym together."',
      'options': ['We', 'They', 'You', 'He'],
      'correct': 0,
      'explanation': '"We" is the correct pronoun for "John and I" (plural including speaker).',
      'difficulty': 1,
    },
    {
      'id': 503,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text: "The cat is sleeping. ___ is very tired."',
      'options': ['He', 'She', 'It', 'They'],
      'correct': 2,
      'explanation': '"It" is the correct pronoun for animals and objects.',
      'difficulty': 1,
    },
    {
      'id': 504,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text: "My parents are on vacation. ___ are in Hawaii."',
      'options': ['We', 'They', 'You', 'He'],
      'correct': 1,
      'explanation': '"They" is the correct pronoun for "my parents" (plural).',
      'difficulty': 1,
    },
    {
      'id': 505,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text: "___ am from Mexico. I live in Guadalajara."',
      'options': ['I', 'You', 'He', 'She'],
      'correct': 0,
      'explanation': '"I" is the correct pronoun for the speaker.',
      'difficulty': 1,
    },
    {
      'id': 506,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text: "___ are a student, right? What do you study?"',
      'options': ['I', 'We', 'You', 'They'],
      'correct': 2,
      'explanation': '"You" is the correct pronoun when addressing someone directly.',
      'difficulty': 1,
    },
    {
      'id': 507,
      'section': 'Comprensión de Lectura - Pronombres',
      'question': 'Read the text: "Carlos is from Spain. ___ speaks Spanish and English."',
      'options': ['He', 'She', 'It', 'They'],
      'correct': 0,
      'explanation': '"He" is the correct pronoun for Carlos (male).',
      'difficulty': 1,
    },

    // === SECCIÓN 2: Repaso general - 20 preguntas (10 opción múltiple, 10 abiertas) ===
    // 10 preguntas de opción múltiple
    {
      'id': 508,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Choose the correct possessive: "This is ___ book." (de María)',
      'options': ['Maria', 'Maria\'s', 'Maria is', 'Maras'],
      'correct': 1,
      'explanation': 'The possessive form uses apostrophe + s: "Maria\'s book".',
      'difficulty': 2,
    },
    {
      'id': 509,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Complete: "I ___ to the store yesterday."',
      'options': ['go', 'went', 'gone', 'going'],
      'correct': 1,
      'explanation': '"Went" is the past tense of "go".',
      'difficulty': 2,
    },
    {
      'id': 510,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Choose the correct negative: "She ___ like coffee."',
      'options': ['don\'t', 'doesn\'t', 'isn\'t', 'aren\'t'],
      'correct': 1,
      'explanation': '"Doesn\'t" is the correct negative for third person singular.',
      'difficulty': 2,
    },
    {
      'id': 511,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Complete: "___ there a bank near here?"',
      'options': ['Is', 'Are', 'Do', 'Does'],
      'correct': 0,
      'explanation': '"Is there" is used for singular nouns in questions.',
      'difficulty': 2,
    },
    {
      'id': 512,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Choose the correct frequency adverb: "I ___ eat breakfast. (100%)"',
      'options': ['always', 'sometimes', 'never', 'rarely'],
      'correct': 0,
      'explanation': '"Always" means 100% of the time.',
      'difficulty': 1,
    },
    {
      'id': 513,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Complete: "___ you ever been to London?"',
      'options': ['Have', 'Has', 'Did', 'Were'],
      'correct': 0,
      'explanation': '"Have you ever" is the correct present perfect question form.',
      'difficulty': 2,
    },
    {
      'id': 514,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Choose the correct modal: "You ___ smoke here. It\'s prohibited."',
      'options': ['must', 'mustn\'t', 'can', 'might'],
      'correct': 1,
      'explanation': '"Mustn\'t" expresses prohibition.',
      'difficulty': 2,
    },
    {
      'id': 515,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Complete: "When I was young, I ___ play football every day." (past habit)',
      'options': ['used to', 'use to', 'was used to', 'did used to'],
      'correct': 0,
      'explanation': '"Used to" expresses past habits.',
      'difficulty': 2,
    },
    {
      'id': 516,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'Choose the correct passive: "The Mona Lisa ___ by Leonardo da Vinci."',
      'options': ['painted', 'was painted', 'is painted', 'were painted'],
      'correct': 1,
      'explanation': '"Was painted" is the correct passive form.',
      'difficulty': 3,
    },
    {
      'id': 517,
      'section': 'Repaso General - Opción Múltiple',
      'question': 'What time is it? (2:30)',
      'options': ['Two thirty', 'Half past two', 'Both are correct', 'Two and half'],
      'correct': 2,
      'explanation': 'Both "two thirty" and "half past two" are correct.',
      'difficulty': 1,
    },

    // 10 preguntas abiertas (sin opciones, el usuario debe escribir la respuesta)
    {
      'id': 518,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the correct pronoun for "María and I": ___',
      'correctAnswer': 'We',
      'explanation': '"María and I" becomes "We" (plural including speaker).',
      'difficulty': 1,
    },
    {
      'id': 519,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the past tense of "go": ___',
      'correctAnswer': 'went',
      'explanation': 'The past tense of "go" is "went".',
      'difficulty': 1,
    },
    {
      'id': 520,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the negative form of "She likes coffee" using contraction: ___',
      'correctAnswer': 'She doesn\'t like coffee',
      'explanation': 'The negative form is "She doesn\'t like coffee".',
      'difficulty': 2,
    },
    {
      'id': 521,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Complete with "there is" or "there are": ___ two restaurants near here.',
      'correctAnswer': 'There are',
      'explanation': '"There are" is used for plural nouns.',
      'difficulty': 2,
    },
    {
      'id': 522,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the correct frequency adverb meaning 0% of the time: ___',
      'correctAnswer': 'never',
      'explanation': '"Never" means 0% of the time.',
      'difficulty': 1,
    },
    {
      'id': 523,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Complete with "have" or "has": ___ you finished your homework?',
      'correctAnswer': 'Have',
      'explanation': '"Have" is used with "you" in present perfect questions.',
      'difficulty': 2,
    },
    {
      'id': 524,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the contraction of "must not": ___',
      'correctAnswer': 'mustn\'t',
      'explanation': 'The contraction of "must not" is "mustn\'t".',
      'difficulty': 2,
    },
    {
      'id': 525,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Complete with "used to": I ___ live in London, but now I live in Paris.',
      'correctAnswer': 'used to',
      'explanation': '"Used to" expresses past habits or states.',
      'difficulty': 2,
    },
    {
      'id': 526,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the passive form: "They built the bridge in 1900." → The bridge ___ in 1900.',
      'correctAnswer': 'was built',
      'explanation': 'The passive form is "was built".',
      'difficulty': 3,
    },
    {
      'id': 527,
      'section': 'Repaso General - Preguntas Abiertas',
      'type': 'open_ended',
      'question': 'Write the time in English: 3:45 (two ways)',
      'correctAnswer': 'three forty-five / quarter to four',
      'explanation': 'Two correct ways: "three forty-five" and "quarter to four".',
      'difficulty': 2,
    },

    // === SECCIÓN 3: Repaso de Pasado, Presente y Futuro - 13 preguntas de opción múltiple ===
    {
      'id': 528,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with past simple: "I ___ (see) a great movie yesterday."',
      'options': ['see', 'saw', 'seen', 'have seen'],
      'correct': 1,
      'explanation': 'Past simple of "see" is "saw".',
      'difficulty': 2,
    },
    {
      'id': 529,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with present perfect: "She ___ (visit) Paris three times."',
      'options': ['visited', 'has visited', 'have visited', 'visits'],
      'correct': 1,
      'explanation': 'Present perfect: "has visited" (she, third person).',
      'difficulty': 2,
    },
    {
      'id': 530,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with future: "They ___ (arrive) tomorrow at 5 PM."',
      'options': ['will arrive', 'arrive', 'arrived', 'have arrived'],
      'correct': 0,
      'explanation': '"Will arrive" expresses future action.',
      'difficulty': 2,
    },
    {
      'id': 531,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Choose the past participle of "eat":',
      'options': ['ate', 'eaten', 'eat', 'eating'],
      'correct': 1,
      'explanation': 'The past participle of "eat" is "eaten".',
      'difficulty': 2,
    },
    {
      'id': 532,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete conditional: "If I had money, I ___ buy a car."',
      'options': ['will', 'would', 'can', 'could'],
      'correct': 1,
      'explanation': '"Would" is used in conditional sentences (second conditional).',
      'difficulty': 3,
    },
    {
      'id': 533,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with present simple: "He ___ (work) in a bank."',
      'options': ['work', 'works', 'working', 'worked'],
      'correct': 1,
      'explanation': 'Present simple third person: "works".',
      'difficulty': 1,
    },
    {
      'id': 534,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with past progressive: "I ___ (watch) TV when you called."',
      'options': ['watched', 'was watching', 'were watching', 'have watched'],
      'correct': 1,
      'explanation': 'Past progressive: "was watching" (I, singular).',
      'difficulty': 2,
    },
    {
      'id': 535,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Choose the correct present perfect negative: "They ___ finished yet."',
      'options': ['haven\'t', 'hasn\'t', 'didn\'t', 'don\'t'],
      'correct': 0,
      'explanation': 'Present perfect negative: "haven\'t finished" (they).',
      'difficulty': 2,
    },
    {
      'id': 536,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with future: "I ___ (meet) my friends tonight." (plan)',
      'options': ['am meeting', 'will meet', 'meet', 'Both 1 and 2'],
      'correct': 3,
      'explanation': 'Both "am meeting" and "will meet" can express future plans.',
      'difficulty': 2,
    },
    {
      'id': 537,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Choose the past tense of "write":',
      'options': ['writed', 'wrote', 'written', 'writing'],
      'correct': 1,
      'explanation': 'Past tense of "write" is "wrote".',
      'difficulty': 2,
    },
    {
      'id': 538,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with present perfect: "I ___ never ___ (be) to Japan."',
      'options': ['have/be', 'have/been', 'has/been', 'did/be'],
      'correct': 1,
      'explanation': 'Present perfect: "have never been".',
      'difficulty': 2,
    },
    {
      'id': 539,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete conditional: "If it rains, we ___ stay home."',
      'options': ['will', 'would', 'can', 'could'],
      'correct': 0,
      'explanation': 'First conditional: "will" + infinitive.',
      'difficulty': 3,
    },
    {
      'id': 540,
      'section': 'Pasado, Presente y Futuro',
      'question': 'Complete with past simple: "They ___ (go) to the beach last summer."',
      'options': ['go', 'went', 'gone', 'have gone'],
      'correct': 1,
      'explanation': 'Past simple of "go" is "went".',
      'difficulty': 2,
    },
  ],
},
    {
  'id': 6,
  'title': 'Book 6: BWES Level Six',
  'description': 'Comprehensive exam covering advanced grammar, reading comprehension, and writing skills',
  'icon': '📓',
  'color': 0xFFC2185B, // Rosa oscuro
  'type': 'exam',
  'totalQuestions': 40,
  'passingScore': 70,
  'gradingScale': {
    '1-2': 'Ni siquiera lo estás intentando',
    '3-4': 'Reprobado',
    '5-6': 'No está tan mal, pero te falta por mejorar',
    '7-8': 'Bien',
    '9': 'Excelente',
    '10': '¡Perfecto!'
  },
  'exercises': [
    // === SECCIÓN 1: Segunda Condicional - 5 preguntas (4 opción múltiple + 1 abierta) ===
    {
      'id': 601,
      'section': 'Segunda Condicional',
      'type': 'multiple_choice',
      'question': 'Complete the second conditional: "If I ___ a million dollars, I would travel the world."',
      'options': ['have', 'had', 'would have', 'will have'],
      'correct': 1,
      'explanation': 'Second conditional uses "if + past simple, would + infinitive".',
      'difficulty': 3,
    },
    {
      'id': 602,
      'section': 'Segunda Condicional',
      'type': 'multiple_choice',
      'question': 'Choose the correct second conditional: "If she ___ English, she would get a better job."',
      'options': ['speaks', 'spoke', 'would speak', 'has spoken'],
      'correct': 1,
      'explanation': 'Second conditional: "if + past simple" (spoke).',
      'difficulty': 3,
    },
    {
      'id': 603,
      'section': 'Segunda Condicional',
      'type': 'multiple_choice',
      'question': 'Complete: "They would buy a house if they ___ enough money."',
      'options': ['have', 'had', 'would have', 'will have'],
      'correct': 1,
      'explanation': 'Second conditional: "if + past simple" (had).',
      'difficulty': 3,
    },
    {
      'id': 604,
      'section': 'Segunda Condicional',
      'type': 'multiple_choice',
      'question': 'What is the correct negative form? "If I ___ you, I wouldn\'t do that."',
      'options': ['was', 'were', 'wasn\'t', 'weren\'t'],
      'correct': 3,
      'explanation': '"If I were you" is the correct form (using "were" for all persons in second conditional).',
      'difficulty': 3,
    },
    {
      'id': 605,
      'section': 'Segunda Condicional',
      'type': 'open_ended',
      'question': 'Write a second conditional sentence using "win the lottery" and "buy a house":',
      'correctAnswer': 'If I won the lottery, I would buy a house',
      'explanation': 'Second conditional: If + past simple, would + infinitive.',
      'difficulty': 3,
    },

    // === SECCIÓN 2: Presente perfecto - 5 preguntas (4 opción múltiple + 1 abierta) ===
    {
      'id': 606,
      'section': 'Presente Perfecto',
      'type': 'multiple_choice',
      'question': 'Complete: "I ___ to Paris three times."',
      'options': ['have been', 'has been', 'went', 'was'],
      'correct': 0,
      'explanation': 'Present perfect: "have been" expresses experience.',
      'difficulty': 2,
    },
    {
      'id': 607,
      'section': 'Presente Perfecto',
      'type': 'multiple_choice',
      'question': 'Choose the correct negative: "She ___ finished her homework yet."',
      'options': ['haven\'t', 'hasn\'t', 'didn\'t', 'wasn\'t'],
      'correct': 1,
      'explanation': 'Present perfect negative: "hasn\'t finished" (she).',
      'difficulty': 2,
    },
    {
      'id': 608,
      'section': 'Presente Perfecto',
      'type': 'multiple_choice',
      'question': 'Complete: "___ you ever tried sushi?"',
      'options': ['Have', 'Has', 'Did', 'Were'],
      'correct': 0,
      'explanation': 'Present perfect question: "Have you ever..."',
      'difficulty': 2,
    },
    {
      'id': 609,
      'section': 'Presente Perfecto',
      'type': 'multiple_choice',
      'question': 'Choose the correct time expression for present perfect:',
      'options': ['yesterday', 'last week', 'ever', 'ago'],
      'correct': 2,
      'explanation': '"Ever" is commonly used with present perfect (Have you ever...).',
      'difficulty': 2,
    },
    {
      'id': 610,
      'section': 'Presente Perfecto',
      'type': 'open_ended',
      'question': 'Write a present perfect sentence using "never" and "eat sushi":',
      'correctAnswer': 'I have never eaten sushi',
      'explanation': 'Present perfect: have/has + past participle.',
      'difficulty': 2,
    },

    // === SECCIÓN 3: Verbos con dos complementos - 5 preguntas (4 opción múltiple + 1 abierta) ===
    {
      'id': 611,
      'section': 'Verbos con dos complementos',
      'type': 'multiple_choice',
      'question': 'Complete: "She ___ me a letter."',
      'options': ['sent', 'gave', 'wrote', 'All are correct'],
      'correct': 3,
      'explanation': 'All these verbs can take two objects: send someone something, give someone something, write someone something.',
      'difficulty': 3,
    },
    {
      'id': 612,
      'section': 'Verbos con dos complementos',
      'type': 'multiple_choice',
      'question': 'Choose the correct order: "He bought ___."',
      'options': ['a gift for her', 'her a gift', 'Both are correct', 'None'],
      'correct': 2,
      'explanation': 'Both "He bought her a gift" and "He bought a gift for her" are correct.',
      'difficulty': 3,
    },
    {
      'id': 613,
      'section': 'Verbos con dos complementos',
      'type': 'multiple_choice',
      'question': 'Complete: "Can you ___ me the salt?"',
      'options': ['pass', 'give', 'hand', 'All are correct'],
      'correct': 3,
      'explanation': 'All these verbs can be used with two objects: pass/give/hand someone something.',
      'difficulty': 3,
    },
    {
      'id': 614,
      'section': 'Verbos con dos complementos',
      'type': 'multiple_choice',
      'question': 'Which sentence is correct?',
      'options': [
        'I explained him the problem',
        'I explained the problem to him',
        'I explained to him the problem',
        'Both 2 and 3'
      ],
      'correct': 3,
      'explanation': 'With "explain", we use "explain something to someone", not "explain someone something".',
      'difficulty': 3,
    },
    {
      'id': 615,
      'section': 'Verbos con dos complementos',
      'type': 'open_ended',
      'question': 'Write a sentence using "give" with two objects (person and thing):',
      'correctAnswer': 'She gave me a book',
      'explanation': 'Verb with two objects: give + person + thing OR give + thing + to + person.',
      'difficulty': 3,
    },

    // === SECCIÓN 4: Pasado perfecto - 5 preguntas (4 opción múltiple + 1 abierta) ===
    {
      'id': 616,
      'section': 'Pasado Perfecto',
      'type': 'multiple_choice',
      'question': 'Complete: "When I arrived, they ___ already left."',
      'options': ['have', 'had', 'has', 'were'],
      'correct': 1,
      'explanation': 'Past perfect: "had + past participle" for an action before another past action.',
      'difficulty': 3,
    },
    {
      'id': 617,
      'section': 'Pasado Perfecto',
      'type': 'multiple_choice',
      'question': 'Choose the correct form: "She ___ never seen such a beautiful sunset before."',
      'options': ['has', 'have', 'had', 'was'],
      'correct': 2,
      'explanation': 'Past perfect: "had never seen" (action before another past moment).',
      'difficulty': 3,
    },
    {
      'id': 618,
      'section': 'Pasado Perfecto',
      'type': 'multiple_choice',
      'question': 'Complete: "After he ___ eaten, he went for a walk."',
      'options': ['has', 'have', 'had', 'was'],
      'correct': 2,
      'explanation': 'Past perfect: "had eaten" (completed before another past action).',
      'difficulty': 3,
    },
    {
      'id': 619,
      'section': 'Pasado Perfecto',
      'type': 'multiple_choice',
      'question': 'What is the negative form? "They ___ finished when I called."',
      'options': ['hadn\'t', 'haven\'t', 'hasn\'t', 'didn\'t'],
      'correct': 0,
      'explanation': 'Past perfect negative: "hadn\'t finished".',
      'difficulty': 3,
    },
    {
      'id': 620,
      'section': 'Pasado Perfecto',
      'type': 'open_ended',
      'question': 'Write a past perfect sentence using "already" and "finish work" before "go home":',
      'correctAnswer': 'I had already finished work before I went home',
      'explanation': 'Past perfect: had + past participle for the earlier action.',
      'difficulty': 3,
    },

    // === SECCIÓN 5: Lectura de Comprensión #1 + Voz Pasiva (5 preguntas abiertas) ===
    {
      'id': 621,
      'section': 'Lectura #1 - Voz Pasiva',
      'type': 'reading',
      'readingText': 'The Mona Lisa was painted by Leonardo da Vinci in the 16th century. It is considered one of the most famous paintings in the world. The painting is currently displayed at the Louvre Museum in Paris, where it is visited by millions of people every year. The mysterious smile of the woman in the painting has been studied by art experts for centuries. The painting was stolen in 1911 but was recovered two years later.',
      'question': 'According to the text, who was the Mona Lisa painted by?',
      'correctAnswer': 'Leonardo da Vinci',
      'explanation': 'The text states: "The Mona Lisa was painted by Leonardo da Vinci."',
      'difficulty': 3,
    },
    {
      'id': 622,
      'section': 'Lectura #1 - Voz Pasiva',
      'type': 'reading',
      'readingText': 'The Mona Lisa was painted by Leonardo da Vinci in the 16th century. It is considered one of the most famous paintings in the world. The painting is currently displayed at the Louvre Museum in Paris, where it is visited by millions of people every year. The mysterious smile of the woman in the painting has been studied by art experts for centuries. The painting was stolen in 1911 but was recovered two years later.',
      'question': 'Where is the painting currently displayed?',
      'correctAnswer': 'The Louvre Museum in Paris',
      'explanation': 'The text says: "currently displayed at the Louvre Museum in Paris."',
      'difficulty': 3,
    },
    {
      'id': 623,
      'section': 'Lectura #1 - Voz Pasiva',
      'type': 'reading',
      'readingText': 'The Mona Lisa was painted by Leonardo da Vinci in the 16th century. It is considered one of the most famous paintings in the world. The painting is currently displayed at the Louvre Museum in Paris, where it is visited by millions of people every year. The mysterious smile of the woman in the painting has been studied by art experts for centuries. The painting was stolen in 1911 but was recovered two years later.',
      'question': 'What happened to the painting in 1911?',
      'correctAnswer': 'It was stolen',
      'explanation': 'The text states: "The painting was stolen in 1911."',
      'difficulty': 3,
    },
    {
      'id': 624,
      'section': 'Lectura #1 - Voz Pasiva',
      'type': 'reading',
      'question': 'Write a passive voice sentence using the information from the text about visitors:',
      'correctAnswer': 'It is visited by millions of people every year',
      'explanation': 'Passive voice: subject + be + past participle.',
      'difficulty': 3,
    },
    {
      'id': 625,
      'section': 'Lectura #1 - Voz Pasiva',
      'type': 'reading',
      'question': 'Write a passive voice sentence about the smile:',
      'correctAnswer': 'The mysterious smile has been studied by art experts',
      'explanation': 'Present perfect passive: has/have been + past participle.',
      'difficulty': 3,
    },

    // === SECCIÓN 6: Uso de los Reflexive Pronouns - 5 preguntas abiertas ===
    {
      'id': 626,
      'section': 'Reflexive Pronouns',
      'type': 'open_ended',
      'question': 'Complete with the correct reflexive pronoun: "I did my homework by ___."',
      'correctAnswer': 'myself',
      'explanation': 'Reflexive pronoun for "I" is "myself".',
      'difficulty': 2,
    },
    {
      'id': 627,
      'section': 'Reflexive Pronouns',
      'type': 'open_ended',
      'question': 'Complete: "She looked at ___ in the mirror."',
      'correctAnswer': 'herself',
      'explanation': 'Reflexive pronoun for "she" is "herself".',
      'difficulty': 2,
    },
    {
      'id': 628,
      'section': 'Reflexive Pronouns',
      'type': 'open_ended',
      'question': 'Complete: "They enjoyed ___ at the party."',
      'correctAnswer': 'themselves',
      'explanation': 'Reflexive pronoun for "they" is "themselves".',
      'difficulty': 2,
    },
    {
      'id': 629,
      'section': 'Reflexive Pronouns',
      'type': 'open_ended',
      'question': 'Complete: "He fixed the car by ___."',
      'correctAnswer': 'himself',
      'explanation': 'Reflexive pronoun for "he" is "himself".',
      'difficulty': 2,
    },
    {
      'id': 630,
      'section': 'Reflexive Pronouns',
      'type': 'open_ended',
      'question': 'Complete: "We painted the house ___."',
      'correctAnswer': 'ourselves',
      'explanation': 'Reflexive pronoun for "we" is "ourselves".',
      'difficulty': 2,
    },

    // === SECCIÓN 7: Lectura de Comprensión #2 + Artículo "The" (5 preguntas: 4 abiertas + 1 opción múltiple) ===
    {
      'id': 631,
      'section': 'Lectura #2 - Artículo "The"',
      'type': 'reading',
      'readingText': 'The Amazon Rainforest is the largest rainforest in the world. It is located in South America and covers parts of Brazil, Peru, and several other countries. The Amazon River flows through the forest and is the second longest river in the world. The rainforest is home to millions of species of plants and animals. Unfortunately, deforestation is destroying large areas of the forest every year. The future of the Amazon depends on conservation efforts.',
      'question': 'What is the largest rainforest in the world?',
      'correctAnswer': 'The Amazon Rainforest',
      'explanation': 'The text states: "The Amazon Rainforest is the largest rainforest in the world."',
      'difficulty': 2,
    },
    {
      'id': 632,
      'section': 'Lectura #2 - Artículo "The"',
      'type': 'reading',
      'readingText': 'The Amazon Rainforest is the largest rainforest in the world. It is located in South America and covers parts of Brazil, Peru, and several other countries. The Amazon River flows through the forest and is the second longest river in the world. The rainforest is home to millions of species of plants and animals. Unfortunately, deforestation is destroying large areas of the forest every year. The future of the Amazon depends on conservation efforts.',
      'question': 'Where is the Amazon Rainforest located?',
      'correctAnswer': 'South America',
      'explanation': 'The text says: "It is located in South America."',
      'difficulty': 2,
    },
    {
      'id': 633,
      'section': 'Lectura #2 - Artículo "The"',
      'type': 'reading',
      'readingText': 'The Amazon Rainforest is the largest rainforest in the world. It is located in South America and covers parts of Brazil, Peru, and several other countries. The Amazon River flows through the forest and is the second longest river in the world. The rainforest is home to millions of species of plants and animals. Unfortunately, deforestation is destroying large areas of the forest every year. The future of the Amazon depends on conservation efforts.',
      'question': 'What is destroying large areas of the forest?',
      'correctAnswer': 'deforestation',
      'explanation': 'The text states: "deforestation is destroying large areas."',
      'difficulty': 2,
    },
    {
      'id': 634,
      'section': 'Lectura #2 - Artículo "The"',
      'type': 'multiple_choice',
      'question': 'According to the text, why do we use "The" before "Amazon Rainforest"?',
      'options': [
        'Because it\'s a unique thing',
        'Because it\'s plural',
        'Because it\'s a name',
        'Because it\'s an adjective'
      ],
      'correct': 0,
      'explanation': 'We use "the" with unique things: the Amazon Rainforest, the sun, the moon.',
      'difficulty': 2,
    },
    {
      'id': 635,
      'section': 'Lectura #2 - Artículo "The"',
      'type': 'reading',
      'question': 'Write a sentence using "the" with a unique thing from the text:',
      'correctAnswer': 'The Amazon River is the second longest river',
      'explanation': 'Use "the" with unique geographical features.',
      'difficulty': 2,
    },

    // === SECCIÓN 8: Punctuation Tips - 5 preguntas (3 abiertas + 2 opción múltiple) ===
    {
      'id': 636,
      'section': 'Punctuation Tips',
      'type': 'multiple_choice',
      'question': 'Which punctuation mark is used to end a declarative sentence?',
      'options': ['?', '!', '.', ','],
      'correct': 2,
      'explanation': 'A period (.) is used to end declarative sentences.',
      'difficulty': 1,
    },
    {
      'id': 637,
      'section': 'Punctuation Tips',
      'type': 'multiple_choice',
      'question': 'What is the correct punctuation for this sentence: "What time is it"',
      'options': ['What time is it.', 'What time is it?', 'What time is it!', 'What time, is it'],
      'correct': 1,
      'explanation': 'Questions end with a question mark (?).',
      'difficulty': 1,
    },
    {
      'id': 638,
      'section': 'Punctuation Tips',
      'type': 'open_ended',
      'question': 'Add the correct punctuation: "Wow That s amazing"',
      'correctAnswer': 'Wow! That\'s amazing!',
      'explanation': 'Use exclamation marks (!) for strong emotions.',
      'difficulty': 2,
    },
    {
      'id': 639,
      'section': 'Punctuation Tips',
      'type': 'open_ended',
      'question': 'Add commas where needed: "I bought apples oranges and bananas."',
      'correctAnswer': 'I bought apples, oranges, and bananas.',
      'explanation': 'Use commas to separate items in a list.',
      'difficulty': 2,
    },
    {
      'id': 640,
      'section': 'Punctuation Tips',
      'type': 'open_ended',
      'question': 'Add an apostrophe: "The cats toy is under the table."',
      'correctAnswer': 'The cat\'s toy is under the table.',
      'explanation': 'Use apostrophe + s for possession.',
      'difficulty': 2,
    },
  ],
},
  ];

  // ========== DATOS PARA JUEGOS ==========
  static final List<Map<String, dynamic>> wordMatchGame = [
    {
      'word': 'Apple',
      'image': '🍎',
      'options': ['Manzana', 'Naranja', 'Plátano', 'Uva'],
      'correct': 0
    },
    {
      'word': 'House',
      'image': '🏠',
      'options': ['Casa', 'Escuela', 'Hospital', 'Tienda'],
      'correct': 0
    },
    {
      'word': 'Dog',
      'image': '🐕',
      'options': ['Perro', 'Gato', 'Pájaro', 'Pez'],
      'correct': 0
    },
    {
      'word': 'Book',
      'image': '📚',
      'options': ['Libro', 'Lápiz', 'Papel', 'Mesa'],
      'correct': 0
    },
    {
      'word': 'Water',
      'image': '💧',
      'options': ['Agua', 'Leche', 'Jugo', 'Café'],
      'correct': 0
    },
    {
      'word': 'Cat',
      'image': '🐱',
      'options': ['Gato', 'Perro', 'Pájaro', 'Ratón'],
      'correct': 0
    },
    {
      'word': 'Car',
      'image': '🚗',
      'options': ['Coche', 'Moto', 'Bicicleta', 'Avión'],
      'correct': 0
    },
    {
      'word': 'Sun',
      'image': '☀️',
      'options': ['Sol', 'Luna', 'Estrella', 'Nube'],
      'correct': 0
    },
  ];

  static final List<Map<String, dynamic>> spellingGame = [
    {
      'word': 'Hello',
      'hint': 'Greeting',
      'letters': ['H', 'E', 'L', 'L', 'O', 'A', 'Y', 'P']
    },
    {
      'word': 'Thank',
      'hint': 'Gratitude',
      'letters': ['T', 'H', 'A', 'N', 'K', 'S', 'M', 'P']
    },
    {
      'word': 'School',
      'hint': 'Place to learn',
      'letters': ['S', 'C', 'H', 'O', 'O', 'L', 'T', 'P']
    },
    {
      'word': 'Family',
      'hint': 'Parents and children',
      'letters': ['F', 'A', 'M', 'I', 'L', 'Y', 'T', 'P']
    },
    {
      'word': 'Friend',
      'hint': 'Close companion',
      'letters': ['F', 'R', 'I', 'E', 'N', 'D', 'T', 'P']
    },
    {
      'word': 'Water',
      'hint': 'Drink',
      'letters': ['W', 'A', 'T', 'E', 'R', 'S', 'M', 'P']
    },
    {
      'word': 'House',
      'hint': 'Home',
      'letters': ['H', 'O', 'U', 'S', 'E', 'R', 'M', 'P']
    },
    {
      'word': 'Apple',
      'hint': 'Fruit',
      'letters': ['A', 'P', 'P', 'L', 'E', 'R', 'M', 'N']
    },
  ];

  // ========== FRASES PARA PRACTICAR ==========
  static final List<Map<String, dynamic>> dailyPhrases = [
    {
      'english': 'Hello, how are you?',
      'spanish': 'Hola, ¿cómo estás?',
      'category': 'Greetings'
    },
    {
      'english': 'My name is...',
      'spanish': 'Me llamo...',
      'category': 'Introductions'
    },
    {
      'english': 'Thank you very much',
      'spanish': 'Muchas gracias',
      'category': 'Politeness'
    },
    {
      'english': 'I don\'t understand',
      'spanish': 'No entiendo',
      'category': 'Communication'
    },
    {
      'english': 'Can you repeat?',
      'spanish': '¿Puedes repetir?',
      'category': 'Communication'
    },
    {
      'english': 'Where is the bathroom?',
      'spanish': '¿Dónde está el baño?',
      'category': 'Questions'
    },
    {
      'english': 'How much does it cost?',
      'spanish': '¿Cuánto cuesta?',
      'category': 'Shopping'
    },
    {
      'english': 'I\'m hungry',
      'spanish': 'Tengo hambre',
      'category': 'Needs'
    },
    {
      'english': 'Nice to meet you',
      'spanish': 'Mucho gusto',
      'category': 'Introductions'
    },
    {
      'english': 'See you tomorrow',
      'spanish': 'Hasta mañana',
      'category': 'Farewells'
    },
    {
      'english': 'What time is it?',
      'spanish': '¿Qué hora es?',
      'category': 'Time'
    },
    {
      'english': 'I need help',
      'spanish': 'Necesito ayuda',
      'category': 'Needs'
    },
    {
      'english': 'Good luck!',
      'spanish': '¡Buena suerte!',
      'category': 'Politeness'
    },
    {
      'english': 'You are welcome',
      'spanish': 'De nada',
      'category': 'Politeness'
    },
    {
      'english': 'I love you',
      'spanish': 'Te quiero / Te amo',
      'category': 'Feelings'
    },
  ];

  // ========== MÉTODOS DE UTILIDAD ==========
  static List<String> getAllBookCategories() {
    Set<String> categories = {};
    for (var book in bookLessons) {
      for (var exercise in book['exercises']) {
        categories.add(exercise['category'] as String);
      }
    }
    return categories.toList();
  }

  static int getTotalExercisesCount() {
    int count = 0;
    for (var book in bookLessons) {
      count += (book['exercises'] as List).length;
    }
    return count;
  }

  static Map<int, int> getExercisesPerBook() {
    Map<int, int> counts = {};
    for (var book in bookLessons) {
      counts[book['id'] as int] = (book['exercises'] as List).length;
    }
    return counts;
  }
}

// Sistema de Quiz avanzado
class QuizSystem {
  // ========== BANCO DE PREGUNTAS (300 preguntas) ==========
  static final List<Map<String, dynamic>> questionBank = [
    // Nivel 1: Básico (100 preguntas)
    {
      'id': 1,
      'level': 1,
      'question': 'What is the English word for "Hola"?',
      'options': ['Goodbye', 'Hello', 'Thank you', 'Please'],
      'correct': 1,
      'explanation': '"Hola" translates to "Hello" in English.',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 2,
      'level': 1,
      'question': 'How do you say "Gracias" in English?',
      'options': ['Please', 'Sorry', 'Thank you', 'Excuse me'],
      'correct': 2,
      'explanation': '"Gracias" means "Thank you" in English.',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 3,
      'level': 1,
      'question': 'Which is correct for morning greeting?',
      'options': ['Good night', 'Good afternoon', 'Good morning', 'Good evening'],
      'correct': 2,
      'explanation': '"Good morning" is the correct morning greeting.',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 4,
      'level': 1,
      'question': 'What is "Libro" in English?',
      'options': ['Book', 'Pen', 'Table', 'Chair'],
      'correct': 0,
      'explanation': '"Libro" translates to "Book" in English.',
      'category': 'Vocabulary',
      'points': 10
    },
    {
      'id': 5,
      'level': 1,
      'question': 'Complete: "I ___ from Mexico."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 2,
      'explanation': 'The correct form is "I am from Mexico."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 6,
      'level': 1,
      'question': 'What number is "Seven"?',
      'options': ['5', '6', '7', '8'],
      'correct': 2,
      'explanation': '"Seven" is the number 7.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 7,
      'level': 1,
      'question': 'Which color is "Rojo" in English?',
      'options': ['Blue', 'Green', 'Red', 'Yellow'],
      'correct': 2,
      'explanation': '"Rojo" translates to "Red" in English.',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 8,
      'level': 1,
      'question': 'How do you say "Hermano" in English?',
      'options': ['Sister', 'Brother', 'Mother', 'Father'],
      'correct': 1,
      'explanation': '"Hermano" means "Brother" in English.',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 9,
      'level': 1,
      'question': 'Complete: "She ___ a student."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'The correct form is "She is a student."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 10,
      'level': 1,
      'question': 'What is "Buenos días" in English?',
      'options': ['Good afternoon', 'Good evening', 'Good morning', 'Good night'],
      'correct': 2,
      'explanation': '"Buenos días" translates to "Good morning".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 11,
      'level': 1,
      'question': 'How do you say "Adiós" in English?',
      'options': ['Hello', 'Please', 'Goodbye', 'Sorry'],
      'correct': 2,
      'explanation': '"Adiós" means "Goodbye" in English.',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 12,
      'level': 1,
      'question': 'What is "Mesa" in English?',
      'options': ['Chair', 'Table', 'Bed', 'Desk'],
      'correct': 1,
      'explanation': '"Mesa" translates to "Table" in English.',
      'category': 'Vocabulary',
      'points': 10
    },
    {
      'id': 13,
      'level': 1,
      'question': 'Complete: "They ___ happy."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "They are happy."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 14,
      'level': 1,
      'question': 'What number is "Twelve"?',
      'options': ['11', '12', '13', '14'],
      'correct': 1,
      'explanation': '"Twelve" is the number 12.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 15,
      'level': 1,
      'question': 'Which color is "Azul" in English?',
      'options': ['Red', 'Blue', 'Green', 'Yellow'],
      'correct': 1,
      'explanation': '"Azul" translates to "Blue" in English.',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 16,
      'level': 1,
      'question': 'How do you say "Madre" in English?',
      'options': ['Father', 'Sister', 'Mother', 'Brother'],
      'correct': 2,
      'explanation': '"Madre" means "Mother" in English.',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 17,
      'level': 1,
      'question': 'What is "Por favor" in English?',
      'options': ['Thank you', 'Please', 'Sorry', 'Excuse me'],
      'correct': 1,
      'explanation': '"Por favor" translates to "Please".',
      'category': 'Politeness',
      'points': 10
    },
    {
      'id': 18,
      'level': 1,
      'question': 'Complete: "We ___ friends."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "We are friends."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 19,
      'level': 1,
      'question': 'What is "Perro" in English?',
      'options': ['Cat', 'Dog', 'Bird', 'Fish'],
      'correct': 1,
      'explanation': '"Perro" translates to "Dog" in English.',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 20,
      'level': 1,
      'question': 'How do you say "Lo siento" in English?',
      'options': ['Thank you', 'Please', 'Sorry', 'Hello'],
      'correct': 2,
      'explanation': '"Lo siento" means "Sorry" in English.',
      'category': 'Politeness',
      'points': 10
    },
    {
      'id': 21,
      'level': 1,
      'question': 'What is "Casa" in English?',
      'options': ['Car', 'House', 'School', 'Store'],
      'correct': 1,
      'explanation': '"Casa" translates to "House".',
      'category': 'Vocabulary',
      'points': 10
    },
    {
      'id': 22,
      'level': 1,
      'question': 'How do you say "Agua" in English?',
      'options': ['Milk', 'Water', 'Juice', 'Coffee'],
      'correct': 1,
      'explanation': '"Agua" means "Water".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 23,
      'level': 1,
      'question': 'What number is "Five"?',
      'options': ['4', '5', '6', '7'],
      'correct': 1,
      'explanation': '"Five" is the number 5.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 24,
      'level': 1,
      'question': 'Complete: "It ___ a cat."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'The correct form is "It is a cat."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 25,
      'level': 1,
      'question': 'Which color is "Verde" in English?',
      'options': ['Red', 'Blue', 'Green', 'Yellow'],
      'correct': 2,
      'explanation': '"Verde" translates to "Green".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 26,
      'level': 1,
      'question': 'How do you say "Hermana" in English?',
      'options': ['Brother', 'Sister', 'Mother', 'Father'],
      'correct': 1,
      'explanation': '"Hermana" means "Sister".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 27,
      'level': 1,
      'question': 'What is "Manzana" in English?',
      'options': ['Apple', 'Orange', 'Banana', 'Grape'],
      'correct': 0,
      'explanation': '"Manzana" translates to "Apple".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 28,
      'level': 1,
      'question': 'How do you say "Escuela" in English?',
      'options': ['School', 'Hospital', 'Park', 'Store'],
      'correct': 0,
      'explanation': '"Escuela" means "School".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 29,
      'level': 1,
      'question': 'Complete: "You ___ tall."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "You are tall."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 30,
      'level': 1,
      'question': 'What is "Gato" in English?',
      'options': ['Dog', 'Cat', 'Bird', 'Fish'],
      'correct': 1,
      'explanation': '"Gato" translates to "Cat".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 31,
      'level': 1,
      'question': 'How do you say "Buenas noches" in English?',
      'options': ['Good morning', 'Good afternoon', 'Good evening', 'Good night'],
      'correct': 2,
      'explanation': '"Buenas noches" means "Good evening/night".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 32,
      'level': 1,
      'question': 'What number is "Twenty"?',
      'options': ['10', '20', '30', '40'],
      'correct': 1,
      'explanation': '"Twenty" is the number 20.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 33,
      'level': 1,
      'question': 'Which color is "Amarillo" in English?',
      'options': ['Red', 'Blue', 'Green', 'Yellow'],
      'correct': 3,
      'explanation': '"Amarillo" translates to "Yellow".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 34,
      'level': 1,
      'question': 'How do you say "Padre" in English?',
      'options': ['Mother', 'Father', 'Brother', 'Sister'],
      'correct': 1,
      'explanation': '"Padre" means "Father".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 35,
      'level': 1,
      'question': 'What is "Leche" in English?',
      'options': ['Water', 'Milk', 'Juice', 'Coffee'],
      'correct': 1,
      'explanation': '"Leche" translates to "Milk".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 36,
      'level': 1,
      'question': 'How do you say "¿Cómo estás?" in English?',
      'options': ['What is your name?', 'How old are you?', 'How are you?', 'Where are you?'],
      'correct': 2,
      'explanation': '"¿Cómo estás?" means "How are you?".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 37,
      'level': 1,
      'question': 'What number is "Nine"?',
      'options': ['7', '8', '9', '10'],
      'correct': 2,
      'explanation': '"Nine" is the number 9.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 38,
      'level': 1,
      'question': 'Complete: "My name ___ John."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'The correct form is "My name is John."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 39,
      'level': 1,
      'question': 'Which color is "Negro" in English?',
      'options': ['White', 'Black', 'Blue', 'Red'],
      'correct': 1,
      'explanation': '"Negro" translates to "Black".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 40,
      'level': 1,
      'question': 'How do you say "Hijo" in English?',
      'options': ['Daughter', 'Son', 'Brother', 'Father'],
      'correct': 1,
      'explanation': '"Hijo" means "Son".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 41,
      'level': 1,
      'question': 'What is "Plátano" in English?',
      'options': ['Apple', 'Orange', 'Banana', 'Grape'],
      'correct': 2,
      'explanation': '"Plátano" translates to "Banana".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 42,
      'level': 1,
      'question': 'How do you say "Hospital" in English?',
      'options': ['School', 'Hospital', 'Park', 'Store'],
      'correct': 1,
      'explanation': '"Hospital" is the same in English.',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 43,
      'level': 1,
      'question': 'Complete: "The cat ___ black."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'The correct form is "The cat is black."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 44,
      'level': 1,
      'question': 'What is "Pájaro" in English?',
      'options': ['Dog', 'Cat', 'Bird', 'Fish'],
      'correct': 2,
      'explanation': '"Pájaro" translates to "Bird".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 45,
      'level': 1,
      'question': 'How do you say "Mucho gusto" in English?',
      'options': ['How are you?', 'Nice to meet you', 'Thank you', 'You\'re welcome'],
      'correct': 1,
      'explanation': '"Mucho gusto" means "Nice to meet you".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 46,
      'level': 1,
      'question': 'What number is "Fifteen"?',
      'options': ['13', '14', '15', '16'],
      'correct': 2,
      'explanation': '"Fifteen" is the number 15.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 47,
      'level': 1,
      'question': 'Which color is "Blanco" in English?',
      'options': ['White', 'Black', 'Blue', 'Red'],
      'correct': 0,
      'explanation': '"Blanco" translates to "White".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 48,
      'level': 1,
      'question': 'How do you say "Abuelo" in English?',
      'options': ['Grandmother', 'Grandfather', 'Uncle', 'Aunt'],
      'correct': 1,
      'explanation': '"Abuelo" means "Grandfather".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 49,
      'level': 1,
      'question': 'What is "Pan" in English?',
      'options': ['Rice', 'Bread', 'Meat', 'Cheese'],
      'correct': 1,
      'explanation': '"Pan" translates to "Bread".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 50,
      'level': 1,
      'question': 'How do you say "Parque" in English?',
      'options': ['School', 'Hospital', 'Park', 'Store'],
      'correct': 2,
      'explanation': '"Parque" means "Park".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 51,
      'level': 1,
      'question': 'Complete: "We ___ students."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "We are students."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 52,
      'level': 1,
      'question': 'What is "Caballo" in English?',
      'options': ['Dog', 'Cat', 'Horse', 'Bird'],
      'correct': 2,
      'explanation': '"Caballo" translates to "Horse".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 53,
      'level': 1,
      'question': 'How do you say "De nada" in English?',
      'options': ['Thank you', 'You\'re welcome', 'Please', 'Sorry'],
      'correct': 1,
      'explanation': '"De nada" means "You\'re welcome".',
      'category': 'Politeness',
      'points': 10
    },
    {
      'id': 54,
      'level': 1,
      'question': 'What number is "Eight"?',
      'options': ['6', '7', '8', '9'],
      'correct': 2,
      'explanation': '"Eight" is the number 8.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 55,
      'level': 1,
      'question': 'Which color is "Naranja" in English?',
      'options': ['Orange', 'Purple', 'Pink', 'Brown'],
      'correct': 0,
      'explanation': '"Naranja" translates to "Orange".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 56,
      'level': 1,
      'question': 'How do you say "Abuela" in English?',
      'options': ['Grandmother', 'Grandfather', 'Uncle', 'Aunt'],
      'correct': 0,
      'explanation': '"Abuela" means "Grandmother".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 57,
      'level': 1,
      'question': 'What is "Arroz" in English?',
      'options': ['Rice', 'Bread', 'Meat', 'Cheese'],
      'correct': 0,
      'explanation': '"Arroz" translates to "Rice".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 58,
      'level': 1,
      'question': 'How do you say "Tienda" in English?',
      'options': ['School', 'Hospital', 'Store', 'Park'],
      'correct': 2,
      'explanation': '"Tienda" means "Store".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 59,
      'level': 1,
      'question': 'Complete: "They ___ brothers."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "They are brothers."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 60,
      'level': 1,
      'question': 'What is "Vaca" in English?',
      'options': ['Dog', 'Cat', 'Cow', 'Bird'],
      'correct': 2,
      'explanation': '"Vaca" translates to "Cow".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 61,
      'level': 1,
      'question': 'How do you say "¿Cómo te llamas?" in English?',
      'options': ['How are you?', 'What is your name?', 'Where are you?', 'How old are you?'],
      'correct': 1,
      'explanation': '"¿Cómo te llamas?" means "What is your name?".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 62,
      'level': 1,
      'question': 'What number is "Thirteen"?',
      'options': ['11', '12', '13', '14'],
      'correct': 2,
      'explanation': '"Thirteen" is the number 13.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 63,
      'level': 1,
      'question': 'Which color is "Morado" in English?',
      'options': ['Orange', 'Purple', 'Pink', 'Brown'],
      'correct': 1,
      'explanation': '"Morado" translates to "Purple".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 64,
      'level': 1,
      'question': 'How do you say "Tío" in English?',
      'options': ['Uncle', 'Aunt', 'Cousin', 'Nephew'],
      'correct': 0,
      'explanation': '"Tío" means "Uncle".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 65,
      'level': 1,
      'question': 'What is "Pollo" in English?',
      'options': ['Beef', 'Chicken', 'Pork', 'Fish'],
      'correct': 1,
      'explanation': '"Pollo" translates to "Chicken".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 66,
      'level': 1,
      'question': 'How do you say "Restaurante" in English?',
      'options': ['Restaurant', 'Hotel', 'Bank', 'Museum'],
      'correct': 0,
      'explanation': '"Restaurante" means "Restaurant".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 67,
      'level': 1,
      'question': 'Complete: "She ___ my friend."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'The correct form is "She is my friend."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 68,
      'level': 1,
      'question': 'What is "Oso" in English?',
      'options': ['Lion', 'Bear', 'Tiger', 'Elephant'],
      'correct': 1,
      'explanation': '"Oso" translates to "Bear".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 69,
      'level': 1,
      'question': 'How do you say "Hasta luego" in English?',
      'options': ['See you later', 'Goodbye', 'Hello', 'Thank you'],
      'correct': 0,
      'explanation': '"Hasta luego" means "See you later".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 70,
      'level': 1,
      'question': 'What number is "Four"?',
      'options': ['2', '3', '4', '5'],
      'correct': 2,
      'explanation': '"Four" is the number 4.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 71,
      'level': 1,
      'question': 'Which color is "Rosa" in English?',
      'options': ['Orange', 'Purple', 'Pink', 'Brown'],
      'correct': 2,
      'explanation': '"Rosa" translates to "Pink".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 72,
      'level': 1,
      'question': 'How do you say "Tía" in English?',
      'options': ['Uncle', 'Aunt', 'Cousin', 'Nephew'],
      'correct': 1,
      'explanation': '"Tía" means "Aunt".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 73,
      'level': 1,
      'question': 'What is "Pescado" in English?',
      'options': ['Beef', 'Chicken', 'Pork', 'Fish'],
      'correct': 3,
      'explanation': '"Pescado" translates to "Fish".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 74,
      'level': 1,
      'question': 'How do you say "Banco" in English?',
      'options': ['Restaurant', 'Hotel', 'Bank', 'Museum'],
      'correct': 2,
      'explanation': '"Banco" means "Bank".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 75,
      'level': 1,
      'question': 'Complete: "I ___ happy."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 2,
      'explanation': 'The correct form is "I am happy."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 76,
      'level': 1,
      'question': 'What is "León" in English?',
      'options': ['Lion', 'Bear', 'Tiger', 'Elephant'],
      'correct': 0,
      'explanation': '"León" translates to "Lion".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 77,
      'level': 1,
      'question': 'How do you say "Hasta mañana" in English?',
      'options': ['See you later', 'Goodbye', 'See you tomorrow', 'Good night'],
      'correct': 2,
      'explanation': '"Hasta mañana" means "See you tomorrow".',
      'category': 'Greetings',
      'points': 10
    },
    {
      'id': 78,
      'level': 1,
      'question': 'What number is "Sixteen"?',
      'options': ['14', '15', '16', '17'],
      'correct': 2,
      'explanation': '"Sixteen" is the number 16.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 79,
      'level': 1,
      'question': 'Which color is "Marrón" in English?',
      'options': ['Orange', 'Purple', 'Pink', 'Brown'],
      'correct': 3,
      'explanation': '"Marrón" translates to "Brown".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 80,
      'level': 1,
      'question': 'How do you say "Primo" in English?',
      'options': ['Cousin (male)', 'Cousin (female)', 'Nephew', 'Niece'],
      'correct': 0,
      'explanation': '"Primo" means "Cousin (male)".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 81,
      'level': 1,
      'question': 'What is "Jugo" in English?',
      'options': ['Water', 'Milk', 'Juice', 'Coffee'],
      'correct': 2,
      'explanation': '"Jugo" translates to "Juice".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 82,
      'level': 1,
      'question': 'How do you say "Hotel" in English?',
      'options': ['Restaurant', 'Hotel', 'Bank', 'Museum'],
      'correct': 1,
      'explanation': '"Hotel" is the same in English.',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 83,
      'level': 1,
      'question': 'Complete: "You ___ my teacher."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "You are my teacher."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 84,
      'level': 1,
      'question': 'What is "Elefante" in English?',
      'options': ['Lion', 'Bear', 'Tiger', 'Elephant'],
      'correct': 3,
      'explanation': '"Elefante" translates to "Elephant".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 85,
      'level': 1,
      'question': 'How do you say "Con permiso" in English?',
      'options': ['Thank you', 'Excuse me', 'Please', 'Sorry'],
      'correct': 1,
      'explanation': '"Con permiso" means "Excuse me".',
      'category': 'Politeness',
      'points': 10
    },
    {
      'id': 86,
      'level': 1,
      'question': 'What number is "Three"?',
      'options': ['1', '2', '3', '4'],
      'correct': 2,
      'explanation': '"Three" is the number 3.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 87,
      'level': 1,
      'question': 'Which color is "Gris" in English?',
      'options': ['Gray', 'Black', 'White', 'Silver'],
      'correct': 0,
      'explanation': '"Gris" translates to "Gray".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 88,
      'level': 1,
      'question': 'How do you say "Prima" in English?',
      'options': ['Cousin (male)', 'Cousin (female)', 'Nephew', 'Niece'],
      'correct': 1,
      'explanation': '"Prima" means "Cousin (female)".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 89,
      'level': 1,
      'question': 'What is "Café" in English?',
      'options': ['Water', 'Milk', 'Juice', 'Coffee'],
      'correct': 3,
      'explanation': '"Café" translates to "Coffee".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 90,
      'level': 1,
      'question': 'How do you say "Aeropuerto" in English?',
      'options': ['Airport', 'Station', 'Port', 'Terminal'],
      'correct': 0,
      'explanation': '"Aeropuerto" means "Airport".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 91,
      'level': 1,
      'question': 'Complete: "The dogs ___ big."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 1,
      'explanation': 'The correct form is "The dogs are big."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 92,
      'level': 1,
      'question': 'What is "Tigre" in English?',
      'options': ['Lion', 'Bear', 'Tiger', 'Elephant'],
      'correct': 2,
      'explanation': '"Tigre" translates to "Tiger".',
      'category': 'Animals',
      'points': 10
    },
    {
      'id': 93,
      'level': 1,
      'question': 'How do you say "Disculpe" in English?',
      'options': ['Thank you', 'Excuse me', 'Please', 'Sorry'],
      'correct': 1,
      'explanation': '"Disculpe" means "Excuse me".',
      'category': 'Politeness',
      'points': 10
    },
    {
      'id': 94,
      'level': 1,
      'question': 'What number is "Ten"?',
      'options': ['8', '9', '10', '11'],
      'correct': 2,
      'explanation': '"Ten" is the number 10.',
      'category': 'Numbers',
      'points': 10
    },
    {
      'id': 95,
      'level': 1,
      'question': 'Which color is "Plateado" in English?',
      'options': ['Gray', 'Silver', 'Gold', 'White'],
      'correct': 1,
      'explanation': '"Plateado" translates to "Silver".',
      'category': 'Colors',
      'points': 10
    },
    {
      'id': 96,
      'level': 1,
      'question': 'How do you say "Sobrino" in English?',
      'options': ['Nephew', 'Niece', 'Cousin', 'Uncle'],
      'correct': 0,
      'explanation': '"Sobrino" means "Nephew".',
      'category': 'Family',
      'points': 10
    },
    {
      'id': 97,
      'level': 1,
      'question': 'What is "Té" in English?',
      'options': ['Coffee', 'Tea', 'Milk', 'Juice'],
      'correct': 1,
      'explanation': '"Té" translates to "Tea".',
      'category': 'Food & Drinks',
      'points': 10
    },
    {
      'id': 98,
      'level': 1,
      'question': 'How do you say "Estación" in English?',
      'options': ['Airport', 'Station', 'Port', 'Terminal'],
      'correct': 1,
      'explanation': '"Estación" means "Station".',
      'category': 'Places',
      'points': 10
    },
    {
      'id': 99,
      'level': 1,
      'question': 'Complete: "He ___ a doctor."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'The correct form is "He is a doctor."',
      'category': 'Grammar',
      'points': 10
    },
    {
      'id': 100,
      'level': 1,
      'question': 'What is "Mono" in English?',
      'options': ['Monkey', 'Lion', 'Bear', 'Tiger'],
      'correct': 0,
      'explanation': '"Mono" translates to "Monkey".',
      'category': 'Animals',
      'points': 10
    },

    // Nivel 2: Intermedio (100 preguntas)
    {
      'id': 101,
      'level': 2,
      'question': 'What is the opposite of "Hot"?',
      'options': ['Warm', 'Cold', 'Boiling', 'Spicy'],
      'correct': 1,
      'explanation': 'The opposite of "Hot" is "Cold".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 102,
      'level': 2,
      'question': 'Complete: "He ___ to school every day."',
      'options': ['go', 'goes', 'going', 'went'],
      'correct': 1,
      'explanation': 'The correct form is "He goes to school every day."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 103,
      'level': 2,
      'question': 'Which is the correct plural of "Child"?',
      'options': ['Childs', 'Children', 'Childes', 'Childies'],
      'correct': 1,
      'explanation': 'The plural of "Child" is "Children".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 104,
      'level': 2,
      'question': 'What is "Mañana" in English?',
      'options': ['Today', 'Yesterday', 'Tomorrow', 'Now'],
      'correct': 2,
      'explanation': '"Mañana" translates to "Tomorrow".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 105,
      'level': 2,
      'question': 'What is the past tense of "Eat"?',
      'options': ['Eated', 'Ate', 'Eaten', 'Eating'],
      'correct': 1,
      'explanation': 'The past tense of "Eat" is "Ate".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 106,
      'level': 2,
      'question': 'Which is a vegetable?',
      'options': ['Apple', 'Carrot', 'Chicken', 'Bread'],
      'correct': 1,
      'explanation': '"Carrot" is a vegetable.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 107,
      'level': 2,
      'question': 'Complete: "I ___ breakfast at 8 AM."',
      'options': ['have', 'has', 'having', 'had'],
      'correct': 0,
      'explanation': 'The correct form is "I have breakfast at 8 AM."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 108,
      'level': 2,
      'question': 'What is "Verano" in English?',
      'options': ['Winter', 'Spring', 'Summer', 'Autumn'],
      'correct': 2,
      'explanation': '"Verano" translates to "Summer".',
      'category': 'Seasons',
      'points': 15
    },
    {
      'id': 109,
      'level': 2,
      'question': 'What is the opposite of "Big"?',
      'options': ['Large', 'Small', 'Huge', 'Giant'],
      'correct': 1,
      'explanation': 'The opposite of "Big" is "Small".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 110,
      'level': 2,
      'question': 'Complete: "She ___ her homework yesterday."',
      'options': ['do', 'does', 'did', 'doing'],
      'correct': 2,
      'explanation': 'The correct form is "She did her homework yesterday."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 111,
      'level': 2,
      'question': 'Which is the correct plural of "Mouse"?',
      'options': ['Mouses', 'Mice', 'Mousees', 'Mices'],
      'correct': 1,
      'explanation': 'The plural of "Mouse" is "Mice".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 112,
      'level': 2,
      'question': 'What is "Ayer" in English?',
      'options': ['Today', 'Yesterday', 'Tomorrow', 'Now'],
      'correct': 1,
      'explanation': '"Ayer" translates to "Yesterday".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 113,
      'level': 2,
      'question': 'What is the past tense of "Go"?',
      'options': ['Goed', 'Went', 'Gone', 'Going'],
      'correct': 1,
      'explanation': 'The past tense of "Go" is "Went".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 114,
      'level': 2,
      'question': 'Which is a fruit?',
      'options': ['Carrot', 'Broccoli', 'Apple', 'Potato'],
      'correct': 2,
      'explanation': '"Apple" is a fruit.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 115,
      'level': 2,
      'question': 'Complete: "We ___ to the cinema last night."',
      'options': ['go', 'goes', 'went', 'going'],
      'correct': 2,
      'explanation': 'The correct form is "We went to the cinema last night."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 116,
      'level': 2,
      'question': 'What is "Invierno" in English?',
      'options': ['Winter', 'Spring', 'Summer', 'Autumn'],
      'correct': 0,
      'explanation': '"Invierno" translates to "Winter".',
      'category': 'Seasons',
      'points': 15
    },
    {
      'id': 117,
      'level': 2,
      'question': 'What is the opposite of "Fast"?',
      'options': ['Quick', 'Slow', 'Rapid', 'Swift'],
      'correct': 1,
      'explanation': 'The opposite of "Fast" is "Slow".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 118,
      'level': 2,
      'question': 'Complete: "They ___ TV right now."',
      'options': ['watch', 'watches', 'are watching', 'watched'],
      'correct': 2,
      'explanation': 'The correct form is "They are watching TV right now."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 119,
      'level': 2,
      'question': 'Which is the correct plural of "Person"?',
      'options': ['Persons', 'People', 'Persones', 'Peoples'],
      'correct': 1,
      'explanation': 'The plural of "Person" is "People".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 120,
      'level': 2,
      'question': 'What is "Hoy" in English?',
      'options': ['Today', 'Yesterday', 'Tomorrow', 'Now'],
      'correct': 0,
      'explanation': '"Hoy" translates to "Today".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 121,
      'level': 2,
      'question': 'What is the past tense of "See"?',
      'options': ['Seed', 'Saw', 'Seen', 'Seeing'],
      'correct': 1,
      'explanation': 'The past tense of "See" is "Saw".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 122,
      'level': 2,
      'question': 'Which is a dairy product?',
      'options': ['Apple', 'Carrot', 'Milk', 'Bread'],
      'correct': 2,
      'explanation': '"Milk" is a dairy product.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 123,
      'level': 2,
      'question': 'Complete: "He usually ___ coffee in the morning."',
      'options': ['drink', 'drinks', 'drank', 'drinking'],
      'correct': 1,
      'explanation': 'The correct form is "He usually drinks coffee in the morning."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 124,
      'level': 2,
      'question': 'What is "Primavera" in English?',
      'options': ['Winter', 'Spring', 'Summer', 'Autumn'],
      'correct': 1,
      'explanation': '"Primavera" translates to "Spring".',
      'category': 'Seasons',
      'points': 15
    },
    {
      'id': 125,
      'level': 2,
      'question': 'What is the opposite of "Old"?',
      'options': ['Ancient', 'Young', 'New', 'Modern'],
      'correct': 1,
      'explanation': 'The opposite of "Old" (for people) is "Young".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 126,
      'level': 2,
      'question': 'Complete: "I ___ never been to France."',
      'options': ['have', 'has', 'had', 'having'],
      'correct': 0,
      'explanation': 'The correct form is "I have never been to France."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 127,
      'level': 2,
      'question': 'Which is the correct plural of "Tooth"?',
      'options': ['Tooths', 'Teeth', 'Toothes', 'Teeths'],
      'correct': 1,
      'explanation': 'The plural of "Tooth" is "Teeth".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 128,
      'level': 2,
      'question': 'What is "Noche" in English?',
      'options': ['Morning', 'Afternoon', 'Evening', 'Night'],
      'correct': 3,
      'explanation': '"Noche" translates to "Night".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 129,
      'level': 2,
      'question': 'What is the past tense of "Write"?',
      'options': ['Writed', 'Wrote', 'Written', 'Writing'],
      'correct': 1,
      'explanation': 'The past tense of "Write" is "Wrote".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 130,
      'level': 2,
      'question': 'Which is a grain?',
      'options': ['Apple', 'Carrot', 'Rice', 'Milk'],
      'correct': 2,
      'explanation': '"Rice" is a grain.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 131,
      'level': 2,
      'question': 'Complete: "She ___ already eaten."',
      'options': ['have', 'has', 'had', 'having'],
      'correct': 1,
      'explanation': 'The correct form is "She has already eaten."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 132,
      'level': 2,
      'question': 'What is "Otoño" in English?',
      'options': ['Winter', 'Spring', 'Summer', 'Autumn'],
      'correct': 3,
      'explanation': '"Otoño" translates to "Autumn".',
      'category': 'Seasons',
      'points': 15
    },
    {
      'id': 133,
      'level': 2,
      'question': 'What is the opposite of "Happy"?',
      'options': ['Joyful', 'Sad', 'Excited', 'Content'],
      'correct': 1,
      'explanation': 'The opposite of "Happy" is "Sad".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 134,
      'level': 2,
      'question': 'Complete: "We ___ studying English for two years."',
      'options': ['have been', 'has been', 'had been', 'are'],
      'correct': 0,
      'explanation': 'The correct form is "We have been studying English for two years."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 135,
      'level': 2,
      'question': 'Which is the correct plural of "Foot"?',
      'options': ['Foots', 'Feet', 'Footes', 'Feets'],
      'correct': 1,
      'explanation': 'The plural of "Foot" is "Feet".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 136,
      'level': 2,
      'question': 'What is "Tarde" in English?',
      'options': ['Morning', 'Afternoon', 'Evening', 'Night'],
      'correct': 1,
      'explanation': '"Tarde" translates to "Afternoon".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 137,
      'level': 2,
      'question': 'What is the past tense of "Drink"?',
      'options': ['Drinked', 'Drank', 'Drunk', 'Drinking'],
      'correct': 1,
      'explanation': 'The past tense of "Drink" is "Drank".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 138,
      'level': 2,
      'question': 'Which is a protein source?',
      'options': ['Apple', 'Carrot', 'Chicken', 'Bread'],
      'correct': 2,
      'explanation': '"Chicken" is a protein source.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 139,
      'level': 2,
      'question': 'Complete: "They ___ finished their work."',
      'options': ['have', 'has', 'had', 'having'],
      'correct': 0,
      'explanation': 'The correct form is "They have finished their work."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 140,
      'level': 2,
      'question': 'What is "Lunes" in English?',
      'options': ['Monday', 'Tuesday', 'Wednesday', 'Thursday'],
      'correct': 0,
      'explanation': '"Lunes" translates to "Monday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 141,
      'level': 2,
      'question': 'What is the opposite of "Rich"?',
      'options': ['Wealthy', 'Poor', 'Expensive', 'Affluent'],
      'correct': 1,
      'explanation': 'The opposite of "Rich" is "Poor".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 142,
      'level': 2,
      'question': 'Complete: "If I ___ time, I will help you."',
      'options': ['have', 'has', 'had', 'will have'],
      'correct': 0,
      'explanation': 'The correct form is "If I have time, I will help you."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 143,
      'level': 2,
      'question': 'Which is the correct plural of "Man"?',
      'options': ['Mans', 'Men', 'Manes', 'Mens'],
      'correct': 1,
      'explanation': 'The plural of "Man" is "Men".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 144,
      'level': 2,
      'question': 'What is "Mañana" (time of day) in English?',
      'options': ['Morning', 'Afternoon', 'Evening', 'Night'],
      'correct': 0,
      'explanation': '"Mañana" (time of day) translates to "Morning".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 145,
      'level': 2,
      'question': 'What is the past tense of "Run"?',
      'options': ['Runned', 'Ran', 'Run', 'Running'],
      'correct': 1,
      'explanation': 'The past tense of "Run" is "Ran".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 146,
      'level': 2,
      'question': 'Which is a citrus fruit?',
      'options': ['Apple', 'Orange', 'Banana', 'Grape'],
      'correct': 1,
      'explanation': '"Orange" is a citrus fruit.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 147,
      'level': 2,
      'question': 'Complete: "He ___ be here soon."',
      'options': ['will', 'would', 'shall', 'should'],
      'correct': 0,
      'explanation': 'The correct form is "He will be here soon."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 148,
      'level': 2,
      'question': 'What is "Martes" in English?',
      'options': ['Monday', 'Tuesday', 'Wednesday', 'Thursday'],
      'correct': 1,
      'explanation': '"Martes" translates to "Tuesday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 149,
      'level': 2,
      'question': 'What is the opposite of "Full"?',
      'options': ['Empty', 'Complete', 'Whole', 'Total'],
      'correct': 0,
      'explanation': 'The opposite of "Full" is "Empty".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 150,
      'level': 2,
      'question': 'Complete: "She ___ speak three languages."',
      'options': ['can', 'could', 'will', 'would'],
      'correct': 0,
      'explanation': 'The correct form is "She can speak three languages."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 151,
      'level': 2,
      'question': 'Which is the correct plural of "Woman"?',
      'options': ['Womans', 'Women', 'Womanes', 'Womens'],
      'correct': 1,
      'explanation': 'The plural of "Woman" is "Women".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 152,
      'level': 2,
      'question': 'What is "Mediodía" in English?',
      'options': ['Morning', 'Noon', 'Afternoon', 'Evening'],
      'correct': 1,
      'explanation': '"Mediodía" translates to "Noon".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 153,
      'level': 2,
      'question': 'What is the past tense of "Take"?',
      'options': ['Taked', 'Took', 'Taken', 'Taking'],
      'correct': 1,
      'explanation': 'The past tense of "Take" is "Took".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 154,
      'level': 2,
      'question': 'Which is a root vegetable?',
      'options': ['Apple', 'Carrot', 'Orange', 'Banana'],
      'correct': 1,
      'explanation': '"Carrot" is a root vegetable.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 155,
      'level': 2,
      'question': 'Complete: "They ___ like to go swimming."',
      'options': ['do', 'does', 'did', 'would'],
      'correct': 3,
      'explanation': 'The correct form is "They would like to go swimming."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 156,
      'level': 2,
      'question': 'What is "Miércoles" in English?',
      'options': ['Monday', 'Tuesday', 'Wednesday', 'Thursday'],
      'correct': 2,
      'explanation': '"Miércoles" translates to "Wednesday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 157,
      'level': 2,
      'question': 'What is the opposite of "Easy"?',
      'options': ['Simple', 'Difficult', 'Hard', 'Both 2 and 3'],
      'correct': 3,
      'explanation': 'The opposite of "Easy" is "Difficult" or "Hard".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 158,
      'level': 2,
      'question': 'Complete: "I ___ rather stay home tonight."',
      'options': ['will', 'would', 'could', 'should'],
      'correct': 1,
      'explanation': 'The correct form is "I would rather stay home tonight."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 159,
      'level': 2,
      'question': 'Which is the correct plural of "Leaf"?',
      'options': ['Leafs', 'Leaves', 'Leafes', 'Leavs'],
      'correct': 1,
      'explanation': 'The plural of "Leaf" is "Leaves".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 160,
      'level': 2,
      'question': 'What is "Medianoche" in English?',
      'options': ['Morning', 'Noon', 'Midnight', 'Evening'],
      'correct': 2,
      'explanation': '"Medianoche" translates to "Midnight".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 161,
      'level': 2,
      'question': 'What is the past tense of "Give"?',
      'options': ['Gived', 'Gave', 'Given', 'Giving'],
      'correct': 1,
      'explanation': 'The past tense of "Give" is "Gave".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 162,
      'level': 2,
      'question': 'Which is a tropical fruit?',
      'options': ['Apple', 'Banana', 'Carrot', 'Potato'],
      'correct': 1,
      'explanation': '"Banana" is a tropical fruit.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 163,
      'level': 2,
      'question': 'Complete: "You ___ see a doctor if you feel sick."',
      'options': ['will', 'would', 'could', 'should'],
      'correct': 3,
      'explanation': 'The correct form is "You should see a doctor if you feel sick."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 164,
      'level': 2,
      'question': 'What is "Jueves" in English?',
      'options': ['Monday', 'Tuesday', 'Wednesday', 'Thursday'],
      'correct': 3,
      'explanation': '"Jueves" translates to "Thursday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 165,
      'level': 2,
      'question': 'What is the opposite of "Light" (weight)?',
      'options': ['Heavy', 'Dark', 'Bright', 'Clear'],
      'correct': 0,
      'explanation': 'The opposite of "Light" (weight) is "Heavy".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 166,
      'level': 2,
      'question': 'Complete: "We ___ go to the beach tomorrow."',
      'options': ['will', 'would', 'could', 'might'],
      'correct': 3,
      'explanation': '"We might go to the beach tomorrow" is correct.',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 167,
      'level': 2,
      'question': 'Which is the correct plural of "Knife"?',
      'options': ['Knifes', 'Knives', 'Knifees', 'Knivs'],
      'correct': 1,
      'explanation': 'The plural of "Knife" is "Knives".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 168,
      'level': 2,
      'question': 'What is "Semana" in English?',
      'options': ['Week', 'Month', 'Year', 'Day'],
      'correct': 0,
      'explanation': '"Semana" translates to "Week".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 169,
      'level': 2,
      'question': 'What is the past tense of "Speak"?',
      'options': ['Speaked', 'Spoke', 'Spoken', 'Speaking'],
      'correct': 1,
      'explanation': 'The past tense of "Speak" is "Spoke".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 170,
      'level': 2,
      'question': 'Which is a berry?',
      'options': ['Apple', 'Orange', 'Strawberry', 'Banana'],
      'correct': 2,
      'explanation': '"Strawberry" is a berry.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 171,
      'level': 2,
      'question': 'Complete: "He ___ have called me yesterday."',
      'options': ['will', 'would', 'could', 'should'],
      'correct': 3,
      'explanation': 'The correct form is "He should have called me yesterday."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 172,
      'level': 2,
      'question': 'What is "Viernes" in English?',
      'options': ['Thursday', 'Friday', 'Saturday', 'Sunday'],
      'correct': 1,
      'explanation': '"Viernes" translates to "Friday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 173,
      'level': 2,
      'question': 'What is the opposite of "Wet"?',
      'options': ['Dry', 'Moist', 'Damp', 'Humid'],
      'correct': 0,
      'explanation': 'The opposite of "Wet" is "Dry".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 174,
      'level': 2,
      'question': 'Complete: "She ___ be sleeping right now."',
      'options': ['will', 'would', 'could', 'must'],
      'correct': 3,
      'explanation': 'The correct form is "She must be sleeping right now."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 175,
      'level': 2,
      'question': 'Which is the correct plural of "Life"?',
      'options': ['Lifes', 'Lives', 'Lifees', 'Livs'],
      'correct': 1,
      'explanation': 'The plural of "Life" is "Lives".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 176,
      'level': 2,
      'question': 'What is "Mes" in English?',
      'options': ['Week', 'Month', 'Year', 'Day'],
      'correct': 1,
      'explanation': '"Mes" translates to "Month".',
      'category': 'Time',
      'points': 15
    },
    {
      'id': 177,
      'level': 2,
      'question': 'What is the past tense of "Come"?',
      'options': ['Comed', 'Came', 'Come', 'Coming'],
      'correct': 1,
      'explanation': 'The past tense of "Come" is "Came".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 178,
      'level': 2,
      'question': 'Which is a nut?',
      'options': ['Apple', 'Orange', 'Almond', 'Banana'],
      'correct': 2,
      'explanation': '"Almond" is a nut.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 179,
      'level': 2,
      'question': 'Complete: "I wish I ___ speak French."',
      'options': ['can', 'could', 'will', 'would'],
      'correct': 1,
      'explanation': 'The correct form is "I wish I could speak French."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 180,
      'level': 2,
      'question': 'What is "Sábado" in English?',
      'options': ['Thursday', 'Friday', 'Saturday', 'Sunday'],
      'correct': 2,
      'explanation': '"Sábado" translates to "Saturday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 181,
      'level': 2,
      'question': 'What is the past tense of "Buy"?',
      'options': ['Buyed', 'Bought', 'Brought', 'Buying'],
      'correct': 1,
      'explanation': 'The past tense of "Buy" is "Bought".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 182,
      'level': 2,
      'question': 'Which is a profession?',
      'options': ['Teacher', 'Apple', 'House', 'Dog'],
      'correct': 0,
      'explanation': '"Teacher" is a profession.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 183,
      'level': 2,
      'question': 'What is "Domingo" in English?',
      'options': ['Friday', 'Saturday', 'Sunday', 'Monday'],
      'correct': 2,
      'explanation': '"Domingo" translates to "Sunday".',
      'category': 'Days',
      'points': 15
    },
    {
      'id': 184,
      'level': 2,
      'question': 'Complete: "She ___ a beautiful dress yesterday."',
      'options': ['wear', 'wears', 'wore', 'wearing'],
      'correct': 2,
      'explanation': 'The correct form is "She wore a beautiful dress yesterday."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 185,
      'level': 2,
      'question': 'What is the opposite of "Expensive"?',
      'options': ['Cheap', 'Costly', 'Valuable', 'Pricey'],
      'correct': 0,
      'explanation': 'The opposite of "Expensive" is "Cheap".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 186,
      'level': 2,
      'question': 'Which is a mode of transportation?',
      'options': ['Apple', 'Car', 'House', 'Dog'],
      'correct': 1,
      'explanation': '"Car" is a mode of transportation.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 187,
      'level': 2,
      'question': 'Complete: "They ___ playing football when it started to rain."',
      'options': ['were', 'was', 'are', 'is'],
      'correct': 0,
      'explanation': 'The correct form is "They were playing football when it started to rain."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 188,
      'level': 2,
      'question': 'What is "Enero" in English?',
      'options': ['January', 'February', 'March', 'April'],
      'correct': 0,
      'explanation': '"Enero" translates to "January".',
      'category': 'Months',
      'points': 15
    },
    {
      'id': 189,
      'level': 2,
      'question': 'What is the past participle of "Break"?',
      'options': ['Broke', 'Broken', 'Breaked', 'Breaking'],
      'correct': 1,
      'explanation': 'The past participle of "Break" is "Broken".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 190,
      'level': 2,
      'question': 'Which is a body part?',
      'options': ['Table', 'Chair', 'Hand', 'Book'],
      'correct': 2,
      'explanation': '"Hand" is a body part.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 191,
      'level': 2,
      'question': 'Complete: "He ___ his keys yesterday."',
      'options': ['lose', 'loses', 'lost', 'losing'],
      'correct': 2,
      'explanation': 'The correct form is "He lost his keys yesterday."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 192,
      'level': 2,
      'question': 'What is "Febrero" in English?',
      'options': ['January', 'February', 'March', 'April'],
      'correct': 1,
      'explanation': '"Febrero" translates to "February".',
      'category': 'Months',
      'points': 15
    },
    {
      'id': 193,
      'level': 2,
      'question': 'What is the opposite of "Beautiful"?',
      'options': ['Pretty', 'Ugly', 'Handsome', 'Attractive'],
      'correct': 1,
      'explanation': 'The opposite of "Beautiful" is "Ugly".',
      'category': 'Adjectives',
      'points': 15
    },
    {
      'id': 194,
      'level': 2,
      'question': 'Which is a piece of furniture?',
      'options': ['Apple', 'Chair', 'Dog', 'Car'],
      'correct': 1,
      'explanation': '"Chair" is a piece of furniture.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 195,
      'level': 2,
      'question': 'Complete: "If it ___ tomorrow, we will stay home."',
      'options': ['rain', 'rains', 'rained', 'raining'],
      'correct': 1,
      'explanation': 'The correct form is "If it rains tomorrow, we will stay home."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 196,
      'level': 2,
      'question': 'What is "Marzo" in English?',
      'options': ['January', 'February', 'March', 'April'],
      'correct': 2,
      'explanation': '"Marzo" translates to "March".',
      'category': 'Months',
      'points': 15
    },
    {
      'id': 197,
      'level': 2,
      'question': 'What is the past tense of "Catch"?',
      'options': ['Catcht', 'Caught', 'Catched', 'Catch'],
      'correct': 1,
      'explanation': 'The past tense of "Catch" is "Caught".',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 198,
      'level': 2,
      'question': 'Which is a type of weather?',
      'options': ['Rainy', 'Apple', 'Chair', 'Dog'],
      'correct': 0,
      'explanation': '"Rainy" is a type of weather.',
      'category': 'Vocabulary',
      'points': 15
    },
    {
      'id': 199,
      'level': 2,
      'question': 'Complete: "We ___ a movie last night."',
      'options': ['see', 'saw', 'seen', 'seeing'],
      'correct': 1,
      'explanation': 'The correct form is "We saw a movie last night."',
      'category': 'Grammar',
      'points': 15
    },
    {
      'id': 200,
      'level': 2,
      'question': 'What is "Abril" in English?',
      'options': ['April', 'May', 'June', 'July'],
      'correct': 0,
      'explanation': '"Abril" translates to "April".',
      'category': 'Months',
      'points': 15
    },

    // Nivel 3: Avanzado (100 preguntas)
    {
      'id': 201,
      'level': 3,
      'question': 'Which is the correct past tense of "Go"?',
      'options': ['Goed', 'Went', 'Gone', 'Goes'],
      'correct': 1,
      'explanation': 'The past tense of "Go" is "Went".',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 202,
      'level': 3,
      'question': 'Complete: "If I ___ you, I would study more."',
      'options': ['am', 'was', 'were', 'be'],
      'correct': 2,
      'explanation': 'The correct form is "If I were you, I would study more."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 203,
      'level': 3,
      'question': 'What is the synonym of "Happy"?',
      'options': ['Sad', 'Angry', 'Joyful', 'Tired'],
      'correct': 2,
      'explanation': 'A synonym of "Happy" is "Joyful".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 204,
      'level': 3,
      'question': 'Which is correct: "Much" or "Many" for countable nouns?',
      'options': ['Much', 'Many', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Many" is used for countable nouns.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 205,
      'level': 3,
      'question': 'What is the comparative form of "Good"?',
      'options': ['Gooder', 'Better', 'Best', 'More good'],
      'correct': 1,
      'explanation': 'The comparative of "Good" is "Better".',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 206,
      'level': 3,
      'question': 'Complete: "By next year, I ___ here for five years."',
      'options': ['will be', 'will have been', 'am', 'have been'],
      'correct': 1,
      'explanation': 'The correct form is "By next year, I will have been here for five years."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 207,
      'level': 3,
      'question': 'What is the antonym of "Generous"?',
      'options': ['Kind', 'Stingy', 'Charitable', 'Giving'],
      'correct': 1,
      'explanation': 'The antonym of "Generous" is "Stingy".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 208,
      'level': 3,
      'question': 'Which is correct: "Fewer" or "Less" for countable nouns?',
      'options': ['Fewer', 'Less', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Fewer" is used for countable nouns.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 209,
      'level': 3,
      'question': 'What is the superlative form of "Bad"?',
      'options': ['Badder', 'Worse', 'Worst', 'Most bad'],
      'correct': 2,
      'explanation': 'The superlative of "Bad" is "Worst".',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 210,
      'level': 3,
      'question': 'Complete: "Had I known, I ___ helped you."',
      'options': ['will', 'would', 'would have', 'had'],
      'correct': 2,
      'explanation': 'The correct form is "Had I known, I would have helped you."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 211,
      'level': 3,
      'question': 'What is a synonym for "Beautiful"?',
      'options': ['Ugly', 'Pretty', 'Plain', 'Ordinary'],
      'correct': 1,
      'explanation': 'A synonym for "Beautiful" is "Pretty".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 212,
      'level': 3,
      'question': 'Which is correct: "Who" or "Whom" as an object?',
      'options': ['Who', 'Whom', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Whom" is used as an object.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 213,
      'level': 3,
      'question': 'What is the past participle of "Swim"?',
      'options': ['Swimmed', 'Swam', 'Swum', 'Swimming'],
      'correct': 2,
      'explanation': 'The past participle of "Swim" is "Swum".',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 214,
      'level': 3,
      'question': 'Complete: "Not only ___ late, but he also forgot the documents."',
      'options': ['he was', 'was he', 'did he', 'he did'],
      'correct': 1,
      'explanation': 'The correct form is "Not only was he late, but he also forgot the documents."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 215,
      'level': 3,
      'question': 'What is an antonym for "Courageous"?',
      'options': ['Brave', 'Fearless', 'Cowardly', 'Bold'],
      'correct': 2,
      'explanation': 'An antonym for "Courageous" is "Cowardly".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 216,
      'level': 3,
      'question': 'Which is correct: "Between" or "Among" for more than two?',
      'options': ['Between', 'Among', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Among" is used for more than two items.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 217,
      'level': 3,
      'question': 'What is the gerund form of "Run"?',
      'options': ['Run', 'Ran', 'Running', 'Runned'],
      'correct': 2,
      'explanation': 'The gerund of "Run" is "Running".',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 218,
      'level': 3,
      'question': 'Complete: "I\'d rather you ___ here earlier."',
      'options': ['come', 'came', 'had come', 'have come'],
      'correct': 1,
      'explanation': 'The correct form is "I\'d rather you came here earlier."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 219,
      'level': 3,
      'question': 'What is a synonym for "Intelligent"?',
      'options': ['Smart', 'Stupid', 'Dull', 'Slow'],
      'correct': 0,
      'explanation': 'A synonym for "Intelligent" is "Smart".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 220,
      'level': 3,
      'question': 'Which is correct: "Its" or "It\'s" for possession?',
      'options': ['Its', 'It\'s', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Its" is used for possession.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 221,
      'level': 3,
      'question': 'What is the subjunctive mood used for?',
      'options': ['Facts', 'Wishes', 'Certainty', 'Reality'],
      'correct': 1,
      'explanation': 'The subjunctive mood is used for wishes, suggestions, and hypothetical situations.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 222,
      'level': 3,
      'question': 'Complete: "Were I you, I ___ reconsider."',
      'options': ['will', 'would', 'could', 'should'],
      'correct': 1,
      'explanation': 'The correct form is "Were I you, I would reconsider."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 223,
      'level': 3,
      'question': 'What is an antonym for "Ancient"?',
      'options': ['Old', 'Modern', 'Historic', 'Antique'],
      'correct': 1,
      'explanation': 'An antonym for "Ancient" is "Modern".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 224,
      'level': 3,
      'question': 'Which is correct: "Lay" or "Lie" (to recline)?',
      'options': ['Lay', 'Lie', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Lie" means to recline.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 225,
      'level': 3,
      'question': 'What is a phrasal verb?',
      'options': ['A verb with a preposition', 'An irregular verb', 'A modal verb', 'A linking verb'],
      'correct': 0,
      'explanation': 'A phrasal verb is a verb combined with a preposition or adverb.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 226,
      'level': 3,
      'question': 'Complete: "By the time he arrives, we ___ dinner."',
      'options': ['will finish', 'will have finished', 'finish', 'finished'],
      'correct': 1,
      'explanation': 'The correct form is "By the time he arrives, we will have finished dinner."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 227,
      'level': 3,
      'question': 'What is a synonym for "Miserable"?',
      'options': ['Happy', 'Joyful', 'Unhappy', 'Content'],
      'correct': 2,
      'explanation': 'A synonym for "Miserable" is "Unhappy".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 228,
      'level': 3,
      'question': 'Which is correct: "Who\'s" or "Whose" for possession?',
      'options': ['Who\'s', 'Whose', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Whose" is used for possession.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 229,
      'level': 3,
      'question': 'What is an irregular plural?',
      'options': ['Adding -s', 'Adding -es', 'Changing the word', 'No change'],
      'correct': 2,
      'explanation': 'Irregular plurals change the word (e.g., child → children).',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 230,
      'level': 3,
      'question': 'Complete: "I demand that he ___ the truth."',
      'options': ['tells', 'tell', 'told', 'has told'],
      'correct': 1,
      'explanation': 'The correct form is "I demand that he tell the truth." (subjunctive)',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 231,
      'level': 3,
      'question': 'What is an antonym for "Expand"?',
      'options': ['Grow', 'Contract', 'Increase', 'Enlarge'],
      'correct': 1,
      'explanation': 'An antonym for "Expand" is "Contract".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 232,
      'level': 3,
      'question': 'Which is correct: "Effect" or "Affect" as a verb?',
      'options': ['Effect', 'Affect', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Affect" is usually a verb.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 233,
      'level': 3,
      'question': 'What is a conditional sentence?',
      'options': ['A question', 'A statement', 'An "if" sentence', 'An exclamation'],
      'correct': 2,
      'explanation': 'A conditional sentence expresses a condition and its result.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 234,
      'level': 3,
      'question': 'Complete: "Had she studied, she ___ passed."',
      'options': ['will', 'would', 'would have', 'had'],
      'correct': 2,
      'explanation': 'The correct form is "Had she studied, she would have passed."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 235,
      'level': 3,
      'question': 'What is a synonym for "Wealthy"?',
      'options': ['Poor', 'Rich', 'Broke', 'Destitute'],
      'correct': 1,
      'explanation': 'A synonym for "Wealthy" is "Rich".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 236,
      'level': 3,
      'question': 'Which is correct: "Then" or "Than" for comparison?',
      'options': ['Then', 'Than', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Than" is used for comparisons.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 237,
      'level': 3,
      'question': 'What is a split infinitive?',
      'options': ['To + adverb + verb', 'To + verb', 'Verb + to', 'Adverb + to + verb'],
      'correct': 0,
      'explanation': 'A split infinitive places an adverb between "to" and the verb.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 238,
      'level': 3,
      'question': 'Complete: "Not until yesterday ___ the news."',
      'options': ['I heard', 'did I hear', 'I have heard', 'heard I'],
      'correct': 1,
      'explanation': 'The correct form is "Not until yesterday did I hear the news."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 239,
      'level': 3,
      'question': 'What is an antonym for "Public"?',
      'options': ['Private', 'Open', 'Shared', 'Common'],
      'correct': 0,
      'explanation': 'An antonym for "Public" is "Private".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 240,
      'level': 3,
      'question': 'Which is correct: "Complement" or "Compliment" for praise?',
      'options': ['Complement', 'Compliment', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Compliment" means praise.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 241,
      'level': 3,
      'question': 'What is passive voice?',
      'options': ['Subject does action', 'Subject receives action', 'Active verb', 'Imperative'],
      'correct': 1,
      'explanation': 'In passive voice, the subject receives the action.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 242,
      'level': 3,
      'question': 'Complete: "Were she here, she ___ know what to do."',
      'options': ['will', 'would', 'could', 'should'],
      'correct': 1,
      'explanation': 'The correct form is "Were she here, she would know what to do."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 243,
      'level': 3,
      'question': 'What is a synonym for "Benevolent"?',
      'options': ['Kind', 'Cruel', 'Selfish', 'Mean'],
      'correct': 0,
      'explanation': 'A synonym for "Benevolent" is "Kind".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 244,
      'level': 3,
      'question': 'Which is correct: "Principal" or "Principle" for a rule?',
      'options': ['Principal', 'Principle', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Principle" means a rule or standard.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 245,
      'level': 3,
      'question': 'What is a dangling modifier?',
      'options': ['A misplaced word', 'A correct modifier', 'A clear modifier', 'A precise modifier'],
      'correct': 0,
      'explanation': 'A dangling modifier doesn\'t clearly modify any word in the sentence.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 246,
      'level': 3,
      'question': 'Complete: "So difficult ___ that few understood it."',
      'options': ['was the lecture', 'the lecture was', 'did the lecture', 'the lecture did'],
      'correct': 0,
      'explanation': 'The correct form is "So difficult was the lecture that few understood it."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 247,
      'level': 3,
      'question': 'What is an antonym for "Vague"?',
      'options': ['Unclear', 'Clear', 'Confusing', 'Ambiguous'],
      'correct': 1,
      'explanation': 'An antonym for "Vague" is "Clear".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 248,
      'level': 3,
      'question': 'Which is correct: "Stationary" or "Stationery" for writing materials?',
      'options': ['Stationary', 'Stationery', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Stationery" refers to writing materials.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 249,
      'level': 3,
      'question': 'What is an oxymoron?',
      'options': ['Two opposite words together', 'A long word', 'A foreign word', 'A technical word'],
      'correct': 0,
      'explanation': 'An oxymoron combines contradictory terms (e.g., "deafening silence").',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 250,
      'level': 3,
      'question': 'Complete: "Little ___ she know what awaited her."',
      'options': ['did', 'does', 'do', 'has'],
      'correct': 0,
      'explanation': 'The correct form is "Little did she know what awaited her."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 251,
      'level': 3,
      'question': 'What is a synonym for "Melancholy"?',
      'options': ['Happy', 'Sad', 'Excited', 'Energetic'],
      'correct': 1,
      'explanation': 'A synonym for "Melancholy" is "Sad".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 252,
      'level': 3,
      'question': 'Which is correct: "Elicit" or "Illicit" for illegal?',
      'options': ['Elicit', 'Illicit', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Illicit" means illegal.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 253,
      'level': 3,
      'question': 'What is a metaphor?',
      'options': ['Direct comparison', 'Indirect comparison', 'Using "like" or "as"', 'Literal meaning'],
      'correct': 1,
      'explanation': 'A metaphor indirectly compares two things.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 254,
      'level': 3,
      'question': 'Complete: "Had I the money, I ___ buy a car."',
      'options': ['will', 'would', 'could', 'should'],
      'correct': 1,
      'explanation': 'The correct form is "Had I the money, I would buy a car."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 255,
      'level': 3,
      'question': 'What is an antonym for "Superficial"?',
      'options': ['Shallow', 'Deep', 'Surface', 'External'],
      'correct': 1,
      'explanation': 'An antonym for "Superficial" is "Deep".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 256,
      'level': 3,
      'question': 'Which is correct: "Allusion" or "Illusion" for a reference?',
      'options': ['Allusion', 'Illusion', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Allusion" is an indirect reference.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 257,
      'level': 3,
      'question': 'What is hyperbole?',
      'options': ['Understatement', 'Exaggeration', 'Literal truth', 'Precision'],
      'correct': 1,
      'explanation': 'Hyperbole is deliberate exaggeration.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 258,
      'level': 3,
      'question': 'Complete: "No sooner ___ than he left."',
      'options': ['he arrived', 'did he arrive', 'had he arrived', 'he had arrived'],
      'correct': 2,
      'explanation': 'The correct form is "No sooner had he arrived than he left."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 259,
      'level': 3,
      'question': 'What is a synonym for "Pragmatic"?',
      'options': ['Practical', 'Theoretical', 'Idealistic', 'Impractical'],
      'correct': 0,
      'explanation': 'A synonym for "Pragmatic" is "Practical".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 260,
      'level': 3,
      'question': 'Which is correct: "Canvas" or "Canvass" for seeking votes?',
      'options': ['Canvas', 'Canvass', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Canvass" means to seek votes.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 261,
      'level': 3,
      'question': 'What is a simile?',
      'options': ['Direct comparison', 'Indirect comparison', 'Using "like" or "as"', 'Both 1 and 3'],
      'correct': 3,
      'explanation': 'A simile directly compares using "like" or "as".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 262,
      'level': 3,
      'question': 'Complete: "Such ___ the noise that I couldn\'t sleep."',
      'options': ['was', 'were', 'did', 'had'],
      'correct': 0,
      'explanation': 'The correct form is "Such was the noise that I couldn\'t sleep."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 263,
      'level': 3,
      'question': 'What is an antonym for "Ephemeral"?',
      'options': ['Temporary', 'Permanent', 'Brief', 'Short-lived'],
      'correct': 1,
      'explanation': 'An antonym for "Ephemeral" is "Permanent".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 264,
      'level': 3,
      'question': 'Which is correct: "Discreet" or "Discrete" for separate?',
      'options': ['Discreet', 'Discrete', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Discrete" means separate.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 265,
      'level': 3,
      'question': 'What is personification?',
      'options': ['Giving human traits to non-humans', 'Comparing two things', 'Exaggerating', 'Understating'],
      'correct': 0,
      'explanation': 'Personification gives human traits to non-human things.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 266,
      'level': 3,
      'question': 'Complete: "Rarely ___ such dedication."',
      'options': ['you see', 'do you see', 'you do see', 'see you'],
      'correct': 1,
      'explanation': 'The correct form is "Rarely do you see such dedication."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 267,
      'level': 3,
      'question': 'What is a synonym for "Lucid"?',
      'options': ['Clear', 'Confusing', 'Vague', 'Unclear'],
      'correct': 0,
      'explanation': 'A synonym for "Lucid" is "Clear".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 268,
      'level': 3,
      'question': 'Which is correct: "Eminent" or "Imminent" for soon?',
      'options': ['Eminent', 'Imminent', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Imminent" means about to happen.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 269,
      'level': 3,
      'question': 'What is alliteration?',
      'options': ['Repeating vowel sounds', 'Repeating consonant sounds', 'Rhyming words', 'Figurative language'],
      'correct': 1,
      'explanation': 'Alliteration repeats consonant sounds at the beginning of words.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 270,
      'level': 3,
      'question': 'Complete: "Hardly ___ when the phone rang."',
      'options': ['I had left', 'had I left', 'I left', 'did I leave'],
      'correct': 1,
      'explanation': 'The correct form is "Hardly had I left when the phone rang."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 271,
      'level': 3,
      'question': 'What is an antonym for "Ruthless"?',
      'options': ['Cruel', 'Merciful', 'Brutal', 'Harsh'],
      'correct': 1,
      'explanation': 'An antonym for "Ruthless" is "Merciful".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 272,
      'level': 3,
      'question': 'Which is correct: "Capital" or "Capitol" for a building?',
      'options': ['Capital', 'Capitol', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Capitol" refers to a building.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 273,
      'level': 3,
      'question': 'What is irony?',
      'options': ['Saying what you mean', 'Opposite of literal meaning', 'Direct meaning', 'Clear expression'],
      'correct': 1,
      'explanation': 'Irony means the opposite of the literal meaning.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 274,
      'level': 3,
      'question': 'Complete: "Scarcely ___ when it started to rain."',
      'options': ['we arrived', 'did we arrive', 'had we arrived', 'we had arrived'],
      'correct': 2,
      'explanation': 'The correct form is "Scarcely had we arrived when it started to rain."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 275,
      'level': 3,
      'question': 'What is a synonym for "Voracious"?',
      'options': ['Small appetite', 'Big appetite', 'Selective', 'Picky'],
      'correct': 1,
      'explanation': 'A synonym for "Voracious" is "having a big appetite".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 276,
      'level': 3,
      'question': 'Which is correct: "Complacent" or "Complaisant" for willing to please?',
      'options': ['Complacent', 'Complaisant', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Complaisant" means willing to please.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 277,
      'level': 3,
      'question': 'What is assonance?',
      'options': ['Repeating vowel sounds', 'Repeating consonant sounds', 'Rhyming words', 'Figurative language'],
      'correct': 0,
      'explanation': 'Assonance repeats vowel sounds.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 278,
      'level': 3,
      'question': 'Complete: "Not only ___ smart, but also hardworking."',
      'options': ['he is', 'is he', 'does he', 'he does'],
      'correct': 1,
      'explanation': 'The correct form is "Not only is he smart, but also hardworking."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 279,
      'level': 3,
      'question': 'What is an antonym for "Benevolent"?',
      'options': ['Kind', 'Cruel', 'Generous', 'Charitable'],
      'correct': 1,
      'explanation': 'An antonym for "Benevolent" is "Cruel".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 280,
      'level': 3,
      'question': 'Which is correct: "Diffuse" or "Defuse" for calm a situation?',
      'options': ['Diffuse', 'Defuse', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Defuse" means to calm a situation.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 281,
      'level': 3,
      'question': 'What is onomatopoeia?',
      'options': ['Words that imitate sounds', 'Repeating sounds', 'Figurative language', 'Direct comparison'],
      'correct': 0,
      'explanation': 'Onomatopoeia uses words that imitate sounds.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 282,
      'level': 3,
      'question': 'Complete: "Only after finishing ___ relax."',
      'options': ['I could', 'could I', 'I can', 'can I'],
      'correct': 1,
      'explanation': 'The correct form is "Only after finishing could I relax."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 283,
      'level': 3,
      'question': 'What is a synonym for "Prolific"?',
      'options': ['Unproductive', 'Productive', 'Lazy', 'Inactive'],
      'correct': 1,
      'explanation': 'A synonym for "Prolific" is "Productive".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 284,
      'level': 3,
      'question': 'Which is correct: "Farther" or "Further" for physical distance?',
      'options': ['Farther', 'Further', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Farther" is for physical distance.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 285,
      'level': 3,
      'question': 'What is a paradox?',
      'options': ['A logical statement', 'A contradictory truth', 'A simple fact', 'A clear idea'],
      'correct': 1,
      'explanation': 'A paradox is a seemingly contradictory statement that may be true.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 286,
      'level': 3,
      'question': 'Complete: "So tired ___ that he fell asleep immediately."',
      'options': ['he was', 'was he', 'did he', 'he did'],
      'correct': 1,
      'explanation': 'The correct form is "So tired was he that he fell asleep immediately."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 287,
      'level': 3,
      'question': 'What is an antonym for "Verbose"?',
      'options': ['Wordy', 'Concise', 'Talkative', 'Loquacious'],
      'correct': 1,
      'explanation': 'An antonym for "Verbose" is "Concise".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 288,
      'level': 3,
      'question': 'Which is correct: "Historic" or "Historical" for important in history?',
      'options': ['Historic', 'Historical', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Historic" means important in history.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 289,
      'level': 3,
      'question': 'What is synecdoche?',
      'options': ['Part represents whole', 'Human traits', 'Exaggeration', 'Comparison'],
      'correct': 0,
      'explanation': 'Synecdoche uses a part to represent the whole.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 290,
      'level': 3,
      'question': 'Complete: "Never before ___ such a sight."',
      'options': ['I saw', 'saw I', 'have I seen', 'I have seen'],
      'correct': 2,
      'explanation': 'The correct form is "Never before have I seen such a sight."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 291,
      'level': 3,
      'question': 'What is a synonym for "Esoteric"?',
      'options': ['Common', 'Obscure', 'Popular', 'Well-known'],
      'correct': 1,
      'explanation': 'A synonym for "Esoteric" is "Obscure".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 292,
      'level': 3,
      'question': 'Which is correct: "Continual" or "Continuous" for without interruption?',
      'options': ['Continual', 'Continuous', 'Both', 'None'],
      'correct': 1,
      'explanation': '"Continuous" means without interruption.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 293,
      'level': 3,
      'question': 'What is metonymy?',
      'options': ['Related term substitution', 'Direct comparison', 'Sound imitation', 'Exaggeration'],
      'correct': 0,
      'explanation': 'Metonymy substitutes a related term.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 294,
      'level': 3,
      'question': 'Complete: "Barely ___ when the trouble started."',
      'options': ['he arrived', 'did he arrive', 'had he arrived', 'he had arrived'],
      'correct': 2,
      'explanation': 'The correct form is "Barely had he arrived when the trouble started."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 295,
      'level': 3,
      'question': 'What is an antonym for "Cacophony"?',
      'options': ['Noise', 'Harmony', 'Discord', 'Dissonance'],
      'correct': 1,
      'explanation': 'An antonym for "Cacophony" is "Harmony".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 296,
      'level': 3,
      'question': 'Which is correct: "Disinterested" or "Uninterested" for impartial?',
      'options': ['Disinterested', 'Uninterested', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Disinterested" means impartial.',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 297,
      'level': 3,
      'question': 'What is an allegory?',
      'options': ['Literal story', 'Symbolic story', 'Short story', 'True story'],
      'correct': 1,
      'explanation': 'An allegory is a symbolic story.',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 298,
      'level': 3,
      'question': 'Complete: "Under no circumstances ___ late."',
      'options': ['you should be', 'should you be', 'you be', 'be you'],
      'correct': 1,
      'explanation': 'The correct form is "Under no circumstances should you be late."',
      'category': 'Grammar',
      'points': 20
    },
    {
      'id': 299,
      'level': 3,
      'question': 'What is a synonym for "Quintessential"?',
      'options': ['Typical', 'Atypical', 'Unusual', 'Rare'],
      'correct': 0,
      'explanation': 'A synonym for "Quintessential" is "Typical".',
      'category': 'Vocabulary',
      'points': 20
    },
    {
      'id': 300,
      'level': 3,
      'question': 'Which is correct: "Ensure" or "Insure" for guarantee?',
      'options': ['Ensure', 'Insure', 'Both', 'None'],
      'correct': 0,
      'explanation': '"Ensure" means to guarantee.',
      'category': 'Grammar',
      'points': 20
    },
  ];

  // ========== SISTEMA DE GENERACIÓN DE QUIZ ==========
  
  static List<Map<String, dynamic>> generateRandomQuiz({
    int totalQuestions = 10,
    String? category,
    String? difficulty,
  }) {
    List<Map<String, dynamic>> availableQuestions = List.from(questionBank);
    
    if (category != null && category != 'All') {
      availableQuestions = availableQuestions
          .where((q) => q['category'] == category)
          .toList();
    }
    
    if (difficulty != null) {
      int starLevel = _getStarLevelFromDifficulty(difficulty);
      availableQuestions = availableQuestions
          .where((q) => q['level'] == starLevel)
          .toList();
    }
    
    if (availableQuestions.isEmpty) {
      return _getDefaultQuestions(totalQuestions);
    }
    
    availableQuestions.shuffle();
    final selectedQuestions = availableQuestions.take(min(totalQuestions, availableQuestions.length)).toList();
    
    for (var question in selectedQuestions) {
      _shuffleOptions(question);
    }
    
    return selectedQuestions;
  }

  static List<Map<String, dynamic>> generateQuizByDifficulty({
    int totalQuestions = 10,
    required String difficulty,
    String? category,
  }) {
    return generateRandomQuiz(
      totalQuestions: totalQuestions,
      category: category,
      difficulty: difficulty,
    );
  }

  static List<Map<String, dynamic>> generateDailyQuiz({
    required String difficulty,
  }) {
    final now = DateTime.now();
    final seed = now.year * 10000 + now.month * 100 + now.day;
    final random = Random(seed);
    
    int starLevel = _getStarLevelFromDifficulty(difficulty);
    List<Map<String, dynamic>> availableQuestions = questionBank
        .where((q) => q['level'] == starLevel)
        .toList();
    
    for (int i = availableQuestions.length - 1; i > 0; i--) {
      final j = random.nextInt(i + 1);
      final temp = availableQuestions[i];
      availableQuestions[i] = availableQuestions[j];
      availableQuestions[j] = temp;
    }
    
    final dailyQuiz = availableQuestions.take(10).toList();
    
    for (var question in dailyQuiz) {
      _shuffleOptions(question);
    }
    
    return dailyQuiz;
  }

  static List<Map<String, dynamic>> generateProgressiveQuiz(
    int totalQuestions, {
    String? difficulty,
  }) {
    final List<Map<String, dynamic>> quiz = [];
    
    final basicCount = (totalQuestions * 0.4).round();
    final intermediateCount = (totalQuestions * 0.4).round();
    final advancedCount = totalQuestions - basicCount - intermediateCount;
    
    final basicQuestions = questionBank
        .where((q) => q['level'] == 1)
        .toList()
          ..shuffle();
    final intermediateQuestions = questionBank
        .where((q) => q['level'] == 2)
        .toList()
          ..shuffle();
    final advancedQuestions = questionBank
        .where((q) => q['level'] == 3)
        .toList()
          ..shuffle();
    
    quiz.addAll(basicQuestions.take(min(basicCount, basicQuestions.length)));
    quiz.addAll(intermediateQuestions.take(min(intermediateCount, intermediateQuestions.length)));
    quiz.addAll(advancedQuestions.take(min(advancedCount, advancedQuestions.length)));
    
    quiz.shuffle();
    
    for (var question in quiz) {
      _shuffleOptions(question);
    }
    
    return quiz;
  }

  // ========== FUNCIONES AUXILIARES ==========
  
  static int _getStarLevelFromDifficulty(String difficulty) {
    switch (difficulty) {
      case 'beginner': return 1;
      case 'intermediate': return 2;
      case 'advanced': return 3;
      default: return 1;
    }
  }

  static List<Map<String, dynamic>> _getDefaultQuestions(int count) {
    List<Map<String, dynamic>> defaults = questionBank.take(5).toList();
    defaults.shuffle();
    return defaults.take(min(count, defaults.length)).toList();
  }

  static void _shuffleOptions(Map<String, dynamic> question) {
    final options = List<String>.from(question['options'] as List);
    final correctIndex = question['correct'] as int;
    final correctAnswer = options[correctIndex];
    
    options.shuffle();
    final newCorrectIndex = options.indexOf(correctAnswer);
    
    question['options'] = options;
    question['correct'] = newCorrectIndex;
  }

  // ========== UTILIDADES ==========
  
  static List<String> getAllCategories() {
    return questionBank
        .map((q) => q['category'] as String)
        .toSet()
        .toList();
  }

  static int getQuestionsCountByDifficulty(int starLevel) {
    return questionBank.where((q) => q['level'] == starLevel).length;
  }

  static Map<int, int> getQuestionsDistribution() {
    return {
      1: questionBank.where((q) => q['level'] == 1).length,
      2: questionBank.where((q) => q['level'] == 2).length,
      3: questionBank.where((q) => q['level'] == 3).length,
    };
  }
}