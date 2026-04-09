class GameData {
  // ========== WORD MATCH GAME (100 ejercicios) ==========
  static final List<Map<String, dynamic>> wordMatchGame = [
    // Ejercicios 1-15 (originales)
    {
      'word': 'Apple',
      'image': '🍎',
      'options': ['Manzana', 'Naranja', 'Plátano', 'Uva'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'House',
      'image': '🏠',
      'options': ['Casa', 'Escuela', 'Hospital', 'Tienda'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Dog',
      'image': '🐕',
      'options': ['Perro', 'Gato', 'Pájaro', 'Pez'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Book',
      'image': '📚',
      'options': ['Libro', 'Lápiz', 'Papel', 'Mesa'],
      'correct': 0,
      'category': 'Objects',
      'difficulty': 'Easy'
    },
    {
      'word': 'Water',
      'image': '💧',
      'options': ['Agua', 'Leche', 'Jugo', 'Café'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Teacher',
      'image': '👨‍🏫',
      'options': ['Maestro', 'Estudiante', 'Doctor', 'Ingeniero'],
      'correct': 0,
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'word': 'Hospital',
      'image': '🏥',
      'options': ['Hospital', 'Escuela', 'Parque', 'Restaurante'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'word': 'Beautiful',
      'image': '✨',
      'options': ['Hermoso', 'Feo', 'Grande', 'Pequeño'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Medium'
    },
    {
      'word': 'To run',
      'image': '🏃',
      'options': ['Correr', 'Caminar', 'Saltar', 'Nadar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Medium'
    },
    {
      'word': 'Computer',
      'image': '💻',
      'options': ['Computadora', 'Teléfono', 'Televisión', 'Radio'],
      'correct': 0,
      'category': 'Technology',
      'difficulty': 'Medium'
    },
    {
      'word': 'Courageous',
      'image': '🦸',
      'options': ['Valiente', 'Cobarde', 'Inteligente', 'Tonto'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'To accomplish',
      'image': '✅',
      'options': ['Lograr', 'Intentar', 'Fallar', 'Empezar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    {
      'word': 'Environment',
      'image': '🌍',
      'options': ['Medio ambiente', 'Ciudad', 'País', 'Planeta'],
      'correct': 0,
      'category': 'Nature',
      'difficulty': 'Hard'
    },
    {
      'word': 'Knowledge',
      'image': '🧠',
      'options': ['Conocimiento', 'Sabiduría', 'Experiencia', 'Educación'],
      'correct': 0,
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'To analyze',
      'image': '🔍',
      'options': ['Analizar', 'Observar', 'Estudiar', 'Examinar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    // Food (15 ejercicios más)
    {
      'word': 'Bread',
      'image': '🍞',
      'options': ['Pan', 'Queso', 'Leche', 'Huevo'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Cheese',
      'image': '🧀',
      'options': ['Queso', 'Yogur', 'Mantequilla', 'Crema'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Egg',
      'image': '🥚',
      'options': ['Huevo', 'Pollo', 'Pescado', 'Carne'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Milk',
      'image': '🥛',
      'options': ['Leche', 'Agua', 'Jugo', 'Refresco'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Rice',
      'image': '🍚',
      'options': ['Arroz', 'Frijoles', 'Pasta', 'Cereal'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Chicken',
      'image': '🍗',
      'options': ['Pollo', 'Pavo', 'Pato', 'Codorniz'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Fish',
      'image': '🐟',
      'options': ['Pescado', 'Camarón', 'Langosta', 'Cangrejo'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Pizza',
      'image': '🍕',
      'options': ['Pizza', 'Hamburguesa', 'Hot dog', 'Taco'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Pasta',
      'image': '🍝',
      'options': ['Pasta', 'Sopa', 'Guiso', 'Cazuela'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Salad',
      'image': '🥗',
      'options': ['Ensalada', 'Verdura', 'Fruta', 'Legumbre'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Soup',
      'image': '🍲',
      'options': ['Sopa', 'Caldo', 'Cremas', 'Potaje'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Ice cream',
      'image': '🍦',
      'options': ['Helado', 'Pastel', 'Galleta', 'Brownie'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Cake',
      'image': '🍰',
      'options': ['Pastel', 'Helado', 'Galleta', 'Dulce'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Coffee',
      'image': '☕',
      'options': ['Café', 'Té', 'Chocolate', 'Mate'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Tea',
      'image': '🫖',
      'options': ['Té', 'Infusión', 'Café', 'Jugo'],
      'correct': 0,
      'category': 'Food',
      'difficulty': 'Easy'
    },
    // Animals (15 ejercicios)
    {
      'word': 'Cat',
      'image': '🐈',
      'options': ['Gato', 'Perro', 'Conejo', 'Hámster'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Bird',
      'image': '🐦',
      'options': ['Pájaro', 'Águila', 'Loro', 'Paloma'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Horse',
      'image': '🐎',
      'options': ['Caballo', 'Burro', 'Cebra', 'Mula'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Cow',
      'image': '🐄',
      'options': ['Vaca', 'Toro', 'Buey', 'Búfalo'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Pig',
      'image': '🐖',
      'options': ['Cerdo', 'Vaca', 'Oveja', 'Cabra'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Sheep',
      'image': '🐑',
      'options': ['Oveja', 'Cabra', 'Llama', 'Alpaca'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Goat',
      'image': '🐐',
      'options': ['Cabra', 'Oveja', 'Ciervo', 'Antílope'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Rabbit',
      'image': '🐇',
      'options': ['Conejo', 'Liebre', 'Ratón', 'Topo'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Lion',
      'image': '🦁',
      'options': ['León', 'Tigre', 'Leopardo', 'Pantera'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Tiger',
      'image': '🐅',
      'options': ['Tigre', 'León', 'Jaguar', 'Puma'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Elephant',
      'image': '🐘',
      'options': ['Elefante', 'Rinoceronte', 'Hipopótamo', 'Mamut'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Giraffe',
      'image': '🦒',
      'options': ['Jirafa', 'Cebra', 'Antílope', 'Okapi'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Monkey',
      'image': '🐒',
      'options': ['Mono', 'Gorila', 'Chimpancé', 'Orangután'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Bear',
      'image': '🐻',
      'options': ['Oso', 'Panda', 'Koala', 'Perezoso'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Fox',
      'image': '🦊',
      'options': ['Zorro', 'Lobo', 'Coyote', 'Perro'],
      'correct': 0,
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    // Clothes (10 ejercicios)
    {
      'word': 'Shirt',
      'image': '👕',
      'options': ['Camisa', 'Pantalón', 'Vestido', 'Falda'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Pants',
      'image': '👖',
      'options': ['Pantalón', 'Camisa', 'Short', 'Jean'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Dress',
      'image': '👗',
      'options': ['Vestido', 'Falda', 'Blusa', 'Traje'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Skirt',
      'image': '👗',
      'options': ['Falda', 'Vestido', 'Short', 'Pantalón'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Shoes',
      'image': '👟',
      'options': ['Zapatos', 'Botas', 'Sandalias', 'Tenis'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Hat',
      'image': '🧢',
      'options': ['Gorra', 'Sombrero', 'Gorro', 'Casco'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Jacket',
      'image': '🧥',
      'options': ['Chaqueta', 'Abrigo', 'Suéter', 'Chamarra'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Medium'
    },
    {
      'word': 'Sweater',
      'image': '👚',
      'options': ['Suéter', 'Bufanda', 'Chaqueta', 'Camiseta'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Medium'
    },
    {
      'word': 'Socks',
      'image': '🧦',
      'options': ['Calcetines', 'Medias', 'Pantuflas', 'Zapatos'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Easy'
    },
    {
      'word': 'Gloves',
      'image': '🧤',
      'options': ['Guantes', 'Mitones', 'Manoplas', 'Mangas'],
      'correct': 0,
      'category': 'Clothes',
      'difficulty': 'Medium'
    },
    // Verbs (15 ejercicios)
    {
      'word': 'To eat',
      'image': '🍽️',
      'options': ['Comer', 'Beber', 'Cocinar', 'Servir'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To drink',
      'image': '🥤',
      'options': ['Beber', 'Comer', 'Sorber', 'Tragar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To sleep',
      'image': '😴',
      'options': ['Dormir', 'Descansar', 'Soñar', 'Despertar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To walk',
      'image': '🚶',
      'options': ['Caminar', 'Correr', 'Saltar', 'Brincar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To talk',
      'image': '🗣️',
      'options': ['Hablar', 'Decir', 'Conversar', 'Platicar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To read',
      'image': '📖',
      'options': ['Leer', 'Escribir', 'Estudiar', 'Aprender'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To write',
      'image': '✍️',
      'options': ['Escribir', 'Dibujar', 'Pintar', 'Trazar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Easy'
    },
    {
      'word': 'To sing',
      'image': '🎤',
      'options': ['Cantar', 'Bailar', 'Actuar', 'Tocar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Medium'
    },
    {
      'word': 'To dance',
      'image': '💃',
      'options': ['Bailar', 'Cantar', 'Saltar', 'Girar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Medium'
    },
    {
      'word': 'To swim',
      'image': '🏊',
      'options': ['Nadar', 'Bucear', 'Flotar', 'Zambullir'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Medium'
    },
    {
      'word': 'To drive',
      'image': '🚗',
      'options': ['Conducir', 'Manejar', 'Pilotar', 'Navegar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Medium'
    },
    {
      'word': 'To fly',
      'image': '✈️',
      'options': ['Volar', 'Planear', 'Ascender', 'Descender'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    {
      'word': 'To build',
      'image': '🏗️',
      'options': ['Construir', 'Crear', 'Diseñar', 'Fabricar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    {
      'word': 'To think',
      'image': '🤔',
      'options': ['Pensar', 'Reflexionar', 'Considerar', 'Meditar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    {
      'word': 'To dream',
      'image': '💭',
      'options': ['Soñar', 'Imaginar', 'Fantasiar', 'Idealizar'],
      'correct': 0,
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    // Adjectives (15 ejercicios)
    {
      'word': 'Big',
      'image': '🏢',
      'options': ['Grande', 'Pequeño', 'Mediano', 'Enorme'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Small',
      'image': '🐜',
      'options': ['Pequeño', 'Grande', 'Diminuto', 'Minúsculo'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Happy',
      'image': '😊',
      'options': ['Feliz', 'Triste', 'Enojado', 'Sorprendido'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Sad',
      'image': '😢',
      'options': ['Triste', 'Feliz', 'Deprimido', 'Melancólico'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Hot',
      'image': '🔥',
      'options': ['Caliente', 'Frío', 'Tibio', 'Helado'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Cold',
      'image': '❄️',
      'options': ['Frío', 'Caliente', 'Templado', 'Helado'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Tall',
      'image': '🌲',
      'options': ['Alto', 'Bajo', 'Mediano', 'Elevado'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Short',
      'image': '🌿',
      'options': ['Bajo', 'Alto', 'Pequeño', 'Reducido'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Easy'
    },
    {
      'word': 'Fast',
      'image': '⚡',
      'options': ['Rápido', 'Lento', 'Veloz', 'Acelerado'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Medium'
    },
    {
      'word': 'Slow',
      'image': '🐢',
      'options': ['Lento', 'Rápido', 'Pausado', 'Tranquilo'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Medium'
    },
    {
      'word': 'Strong',
      'image': '💪',
      'options': ['Fuerte', 'Débil', 'Robusto', 'Poderoso'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Medium'
    },
    {
      'word': 'Weak',
      'image': '🪫',
      'options': ['Débil', 'Fuerte', 'Frágil', 'Delicado'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Medium'
    },
    {
      'word': 'Expensive',
      'image': '💰',
      'options': ['Caro', 'Barato', 'Costoso', 'Valioso'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'Cheap',
      'image': '🏷️',
      'options': ['Barato', 'Caro', 'Económico', 'Accesible'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'Difficult',
      'image': '🧩',
      'options': ['Difícil', 'Fácil', 'Complicado', 'Complejo'],
      'correct': 0,
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    // Places (10 ejercicios más)
    {
      'word': 'School',
      'image': '🏫',
      'options': ['Escuela', 'Colegio', 'Academia', 'Instituto'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Park',
      'image': '🏞️',
      'options': ['Parque', 'Jardín', 'Plaza', 'Bosque'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Store',
      'image': '🏪',
      'options': ['Tienda', 'Mercado', 'Supermercado', 'Comercio'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Restaurant',
      'image': '🍽️',
      'options': ['Restaurante', 'Cafetería', 'Comedor', 'Cantina'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'word': 'Library',
      'image': '📚',
      'options': ['Biblioteca', 'Librería', 'Archivo', 'Hemeroteca'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'word': 'Airport',
      'image': '✈️',
      'options': ['Aeropuerto', 'Aeródromo', 'Terminal', 'Base aérea'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Hard'
    },
    {
      'word': 'Beach',
      'image': '🏖️',
      'options': ['Playa', 'Costa', 'Litoral', 'Mar'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Mountain',
      'image': '🏔️',
      'options': ['Montaña', 'Cerro', 'Monte', 'Cordillera'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'word': 'City',
      'image': '🏙️',
      'options': ['Ciudad', 'Pueblo', 'Metrópolis', 'Urbe'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Farm',
      'image': '🚜',
      'options': ['Granja', 'Rancho', 'Finca', 'Hacienda'],
      'correct': 0,
      'category': 'Places',
      'difficulty': 'Medium'
    }
  ];

  // ========== SPELLING BEE GAME (100 ejercicios) ==========
  static final List<Map<String, dynamic>> spellingGame = [
    // Ejercicios 1-15 (originales)
    {
      'word': 'Hello',
      'hint': 'Common greeting',
      'letters': ['H', 'E', 'L', 'L', 'O', 'A', 'Y', 'P'],
      'category': 'Greetings',
      'difficulty': 'Easy'
    },
    {
      'word': 'Thank',
      'hint': 'Expression of gratitude',
      'letters': ['T', 'H', 'A', 'N', 'K', 'S', 'M', 'P'],
      'category': 'Politeness',
      'difficulty': 'Easy'
    },
    {
      'word': 'School',
      'hint': 'Place of learning',
      'letters': ['S', 'C', 'H', 'O', 'O', 'L', 'T', 'P'],
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Family',
      'hint': 'Parents and children',
      'letters': ['F', 'A', 'M', 'I', 'L', 'Y', 'T', 'P'],
      'category': 'Family',
      'difficulty': 'Easy'
    },
    {
      'word': 'Friend',
      'hint': 'Close companion',
      'letters': ['F', 'R', 'I', 'E', 'N', 'D', 'T', 'P'],
      'category': 'People',
      'difficulty': 'Easy'
    },
    {
      'word': 'Water',
      'hint': 'Essential liquid for life',
      'letters': ['W', 'A', 'T', 'E', 'R', 'L', 'M', 'S'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'Teacher',
      'hint': 'Person who educates',
      'letters': ['T', 'E', 'A', 'C', 'H', 'E', 'R', 'P'],
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'word': 'Beautiful',
      'hint': 'Pleasant to look at',
      'letters': ['B', 'E', 'A', 'U', 'T', 'I', 'F', 'L'],
      'category': 'Adjectives',
      'difficulty': 'Medium'
    },
    {
      'word': 'Morning',
      'hint': 'Early part of the day',
      'letters': ['M', 'O', 'R', 'N', 'I', 'N', 'G', 'A'],
      'category': 'Time',
      'difficulty': 'Medium'
    },
    {
      'word': 'Number',
      'hint': 'Mathematical value',
      'letters': ['N', 'U', 'M', 'B', 'E', 'R', 'S', 'T'],
      'category': 'Mathematics',
      'difficulty': 'Medium'
    },
    {
      'word': 'Knowledge',
      'hint': 'Information and understanding',
      'letters': ['K', 'N', 'O', 'W', 'L', 'E', 'D', 'G'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Important',
      'hint': 'Of great significance',
      'letters': ['I', 'M', 'P', 'O', 'R', 'T', 'A', 'N'],
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'Education',
      'hint': 'Process of teaching and learning',
      'letters': ['E', 'D', 'U', 'C', 'A', 'T', 'I', 'O'],
      'category': 'Education',
      'difficulty': 'Hard'
    },
    {
      'word': 'Different',
      'hint': 'Not the same',
      'letters': ['D', 'I', 'F', 'F', 'E', 'R', 'E', 'N'],
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'Understand',
      'hint': 'Comprehend meaning',
      'letters': ['U', 'N', 'D', 'E', 'R', 'S', 'T', 'A'],
      'category': 'Verbs',
      'difficulty': 'Hard'
    },
    // Easy words (25 más)
    {
      'word': 'Apple',
      'hint': 'A red or green fruit',
      'letters': ['A', 'P', 'P', 'L', 'E', 'R', 'O', 'T'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Dog',
      'hint': 'Man\'s best friend',
      'letters': ['D', 'O', 'G', 'C', 'A', 'T', 'B', 'R'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Cat',
      'hint': 'Feline pet',
      'letters': ['C', 'A', 'T', 'D', 'O', 'G', 'R', 'B'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Book',
      'hint': 'Pages bound together',
      'letters': ['B', 'O', 'O', 'K', 'R', 'E', 'A', 'D'],
      'category': 'Objects',
      'difficulty': 'Easy'
    },
    {
      'word': 'House',
      'hint': 'Place where people live',
      'letters': ['H', 'O', 'U', 'S', 'E', 'M', 'R', 'T'],
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'word': 'Car',
      'hint': 'Vehicle with wheels',
      'letters': ['C', 'A', 'R', 'B', 'U', 'S', 'T', 'O'],
      'category': 'Vehicles',
      'difficulty': 'Easy'
    },
    {
      'word': 'Bus',
      'hint': 'Public transportation',
      'letters': ['B', 'U', 'S', 'C', 'A', 'R', 'T', 'O'],
      'category': 'Vehicles',
      'difficulty': 'Easy'
    },
    {
      'word': 'Tree',
      'hint': 'Tall plant with trunk',
      'letters': ['T', 'R', 'E', 'E', 'P', 'L', 'A', 'N'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'word': 'Sun',
      'hint': 'Star that gives light',
      'letters': ['S', 'U', 'N', 'M', 'O', 'O', 'N', 'R'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'word': 'Moon',
      'hint': 'Earth\'s satellite',
      'letters': ['M', 'O', 'O', 'N', 'S', 'U', 'R', 'T'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'word': 'Star',
      'hint': 'Twinkling object in night sky',
      'letters': ['S', 'T', 'A', 'R', 'M', 'O', 'O', 'N'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'word': 'Bird',
      'hint': 'Animal that flies',
      'letters': ['B', 'I', 'R', 'D', 'F', 'L', 'Y', 'T'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Fish',
      'hint': 'Animal that swims',
      'letters': ['F', 'I', 'S', 'H', 'B', 'R', 'T', 'M'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'word': 'Milk',
      'hint': 'White drink from cow',
      'letters': ['M', 'I', 'L', 'K', 'W', 'T', 'R', 'B'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Bread',
      'hint': 'Baked food from flour',
      'letters': ['B', 'R', 'E', 'A', 'D', 'M', 'L', 'K'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Rice',
      'hint': 'White grain commonly eaten',
      'letters': ['R', 'I', 'C', 'E', 'B', 'E', 'A', 'N'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'word': 'Blue',
      'hint': 'Color of the sky',
      'letters': ['B', 'L', 'U', 'E', 'R', 'E', 'D', 'N'],
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'word': 'Red',
      'hint': 'Color of fire',
      'letters': ['R', 'E', 'D', 'B', 'L', 'U', 'G', 'N'],
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'word': 'Green',
      'hint': 'Color of grass',
      'letters': ['G', 'R', 'E', 'E', 'N', 'B', 'L', 'K'],
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'word': 'Yellow',
      'hint': 'Color of the sun',
      'letters': ['Y', 'E', 'L', 'L', 'O', 'W', 'B', 'R'],
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'word': 'One',
      'hint': 'Single unit',
      'letters': ['O', 'N', 'E', 'T', 'W', 'O', 'R', 'Y'],
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'word': 'Two',
      'hint': 'After one',
      'letters': ['T', 'W', 'O', 'O', 'N', 'E', 'R', 'H'],
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'word': 'Three',
      'hint': 'Number after two',
      'letters': ['T', 'H', 'R', 'E', 'E', 'F', 'O', 'U'],
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'word': 'Four',
      'hint': 'Number after three',
      'letters': ['F', 'O', 'U', 'R', 'T', 'H', 'E', 'V'],
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'word': 'Five',
      'hint': 'Number after four',
      'letters': ['F', 'I', 'V', 'E', 'S', 'I', 'X', 'N'],
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    // Medium words (30 más)
    {
      'word': 'Pencil',
      'hint': 'Writing instrument',
      'letters': ['P', 'E', 'N', 'C', 'I', 'L', 'R', 'S'],
      'category': 'Objects',
      'difficulty': 'Medium'
    },
    {
      'word': 'Table',
      'hint': 'Furniture with flat top',
      'letters': ['T', 'A', 'B', 'L', 'E', 'C', 'H', 'R'],
      'category': 'Furniture',
      'difficulty': 'Medium'
    },
    {
      'word': 'Chair',
      'hint': 'Seat with back',
      'letters': ['C', 'H', 'A', 'I', 'R', 'T', 'B', 'S'],
      'category': 'Furniture',
      'difficulty': 'Medium'
    },
    {
      'word': 'Window',
      'hint': 'Opening in wall with glass',
      'letters': ['W', 'I', 'N', 'D', 'O', 'W', 'S', 'R'],
      'category': 'House',
      'difficulty': 'Medium'
    },
    {
      'word': 'Door',
      'hint': 'Entrance to a room',
      'letters': ['D', 'O', 'O', 'R', 'W', 'A', 'L', 'K'],
      'category': 'House',
      'difficulty': 'Medium'
    },
    {
      'word': 'Kitchen',
      'hint': 'Room for cooking',
      'letters': ['K', 'I', 'T', 'C', 'H', 'E', 'N', 'R'],
      'category': 'House',
      'difficulty': 'Medium'
    },
    {
      'word': 'Garden',
      'hint': 'Area for plants',
      'letters': ['G', 'A', 'R', 'D', 'E', 'N', 'P', 'L'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'Flower',
      'hint': 'Colorful plant part',
      'letters': ['F', 'L', 'O', 'W', 'E', 'R', 'P', 'T'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'Animal',
      'hint': 'Living creature',
      'letters': ['A', 'N', 'I', 'M', 'A', 'L', 'P', 'T'],
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'word': 'Forest',
      'hint': 'Large area with trees',
      'letters': ['F', 'O', 'R', 'E', 'S', 'T', 'W', 'D'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'River',
      'hint': 'Flowing water',
      'letters': ['R', 'I', 'V', 'E', 'R', 'L', 'K', 'S'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'Mountain',
      'hint': 'Large landform',
      'letters': ['M', 'O', 'U', 'N', 'T', 'A', 'I', 'N'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'Ocean',
      'hint': 'Large sea',
      'letters': ['O', 'C', 'E', 'A', 'N', 'S', 'E', 'A'],
      'category': 'Nature',
      'difficulty': 'Medium'
    },
    {
      'word': 'Doctor',
      'hint': 'Medical professional',
      'letters': ['D', 'O', 'C', 'T', 'O', 'R', 'N', 'S'],
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'word': 'Nurse',
      'hint': 'Healthcare worker',
      'letters': ['N', 'U', 'R', 'S', 'E', 'D', 'R', 'T'],
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'word': 'Engineer',
      'hint': 'Designs and builds',
      'letters': ['E', 'N', 'G', 'I', 'N', 'E', 'E', 'R'],
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'word': 'Student',
      'hint': 'Person who studies',
      'letters': ['S', 'T', 'U', 'D', 'E', 'N', 'T', 'R'],
      'category': 'People',
      'difficulty': 'Medium'
    },
    {
      'word': 'Brother',
      'hint': 'Male sibling',
      'letters': ['B', 'R', 'O', 'T', 'H', 'E', 'R', 'S'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'word': 'Sister',
      'hint': 'Female sibling',
      'letters': ['S', 'I', 'S', 'T', 'E', 'R', 'B', 'M'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'word': 'Father',
      'hint': 'Male parent',
      'letters': ['F', 'A', 'T', 'H', 'E', 'R', 'M', 'D'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'word': 'Mother',
      'hint': 'Female parent',
      'letters': ['M', 'O', 'T', 'H', 'E', 'R', 'F', 'S'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'word': 'Breakfast',
      'hint': 'First meal of day',
      'letters': ['B', 'R', 'E', 'A', 'K', 'F', 'A', 'S'],
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Lunch',
      'hint': 'Midday meal',
      'letters': ['L', 'U', 'N', 'C', 'H', 'D', 'R', 'T'],
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Dinner',
      'hint': 'Evening meal',
      'letters': ['D', 'I', 'N', 'N', 'E', 'R', 'L', 'B'],
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Vegetable',
      'hint': 'Healthy plant food',
      'letters': ['V', 'E', 'G', 'E', 'T', 'A', 'B', 'L'],
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Fruit',
      'hint': 'Sweet plant product',
      'letters': ['F', 'R', 'U', 'I', 'T', 'V', 'E', 'G'],
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'word': 'Summer',
      'hint': 'Warm season',
      'letters': ['S', 'U', 'M', 'M', 'E', 'R', 'W', 'I'],
      'category': 'Seasons',
      'difficulty': 'Medium'
    },
    {
      'word': 'Winter',
      'hint': 'Cold season',
      'letters': ['W', 'I', 'N', 'T', 'E', 'R', 'S', 'P'],
      'category': 'Seasons',
      'difficulty': 'Medium'
    },
    {
      'word': 'Spring',
      'hint': 'Season after winter',
      'letters': ['S', 'P', 'R', 'I', 'N', 'G', 'F', 'L'],
      'category': 'Seasons',
      'difficulty': 'Medium'
    },
    {
      'word': 'Autumn',
      'hint': 'Season with falling leaves',
      'letters': ['A', 'U', 'T', 'U', 'M', 'N', 'F', 'L'],
      'category': 'Seasons',
      'difficulty': 'Medium'
    },
    // Hard words (30 más)
    {
      'word': 'Restaurant',
      'hint': 'Place to eat out',
      'letters': ['R', 'E', 'S', 'T', 'A', 'U', 'R', 'A'],
      'category': 'Places',
      'difficulty': 'Hard'
    },
    {
      'word': 'University',
      'hint': 'Higher education institution',
      'letters': ['U', 'N', 'I', 'V', 'E', 'R', 'S', 'I'],
      'category': 'Education',
      'difficulty': 'Hard'
    },
    {
      'word': 'Necessary',
      'hint': 'Essential',
      'letters': ['N', 'E', 'C', 'E', 'S', 'S', 'A', 'R'],
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'Dictionary',
      'hint': 'Book of words',
      'letters': ['D', 'I', 'C', 'T', 'I', 'O', 'N', 'A'],
      'category': 'Books',
      'difficulty': 'Hard'
    },
    {
      'word': 'February',
      'hint': 'Second month',
      'letters': ['F', 'E', 'B', 'R', 'U', 'A', 'R', 'Y'],
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'word': 'Wednesday',
      'hint': 'Midweek day',
      'letters': ['W', 'E', 'D', 'N', 'E', 'S', 'D', 'A'],
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'word': 'Temperature',
      'hint': 'Measure of heat',
      'letters': ['T', 'E', 'M', 'P', 'E', 'R', 'A', 'T'],
      'category': 'Science',
      'difficulty': 'Hard'
    },
    {
      'word': 'Photograph',
      'hint': 'Picture taken with camera',
      'letters': ['P', 'H', 'O', 'T', 'O', 'G', 'R', 'A'],
      'category': 'Technology',
      'difficulty': 'Hard'
    },
    {
      'word': 'Celebrate',
      'hint': 'Have a party',
      'letters': ['C', 'E', 'L', 'E', 'B', 'R', 'A', 'T'],
      'category': 'Actions',
      'difficulty': 'Hard'
    },
    {
      'word': 'Experience',
      'hint': 'Knowledge from doing',
      'letters': ['E', 'X', 'P', 'E', 'R', 'I', 'E', 'N'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Government',
      'hint': 'Ruling body',
      'letters': ['G', 'O', 'V', 'E', 'R', 'N', 'M', 'E'],
      'category': 'Politics',
      'difficulty': 'Hard'
    },
    {
      'word': 'Language',
      'hint': 'System of communication',
      'letters': ['L', 'A', 'N', 'G', 'U', 'A', 'G', 'E'],
      'category': 'Communication',
      'difficulty': 'Hard'
    },
    {
      'word': 'Challenge',
      'hint': 'Difficult task',
      'letters': ['C', 'H', 'A', 'L', 'L', 'E', 'N', 'G'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Achievement',
      'hint': 'Something accomplished',
      'letters': ['A', 'C', 'H', 'I', 'E', 'V', 'E', 'M'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Impossible',
      'hint': 'Not possible',
      'letters': ['I', 'M', 'P', 'O', 'S', 'S', 'I', 'B'],
      'category': 'Adjectives',
      'difficulty': 'Hard'
    },
    {
      'word': 'Phenomenon',
      'hint': 'Remarkable event',
      'letters': ['P', 'H', 'E', 'N', 'O', 'M', 'E', 'N'],
      'category': 'Science',
      'difficulty': 'Hard'
    },
    {
      'word': 'Technology',
      'hint': 'Applied science',
      'letters': ['T', 'E', 'C', 'H', 'N', 'O', 'L', 'O'],
      'category': 'Technology',
      'difficulty': 'Hard'
    },
    {
      'word': 'Psychology',
      'hint': 'Study of mind',
      'letters': ['P', 'S', 'Y', 'C', 'H', 'O', 'L', 'O'],
      'category': 'Science',
      'difficulty': 'Hard'
    },
    {
      'word': 'Philosophy',
      'hint': 'Study of knowledge',
      'letters': ['P', 'H', 'I', 'L', 'O', 'S', 'O', 'P'],
      'category': 'Education',
      'difficulty': 'Hard'
    },
    {
      'word': 'Mathematics',
      'hint': 'Study of numbers',
      'letters': ['M', 'A', 'T', 'H', 'E', 'M', 'A', 'T'],
      'category': 'Education',
      'difficulty': 'Hard'
    },
    {
      'word': 'Independence',
      'hint': 'Freedom from control',
      'letters': ['I', 'N', 'D', 'E', 'P', 'E', 'N', 'D'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Responsibility',
      'hint': 'Being accountable',
      'letters': ['R', 'E', 'S', 'P', 'O', 'N', 'S', 'I'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Communication',
      'hint': 'Sharing information',
      'letters': ['C', 'O', 'M', 'M', 'U', 'N', 'I', 'C'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Entertainment',
      'hint': 'Activity for enjoyment',
      'letters': ['E', 'N', 'T', 'E', 'R', 'T', 'A', 'I'],
      'category': 'Leisure',
      'difficulty': 'Hard'
    },
    {
      'word': 'Environment',
      'hint': 'Surroundings',
      'letters': ['E', 'N', 'V', 'I', 'R', 'O', 'N', 'M'],
      'category': 'Nature',
      'difficulty': 'Hard'
    },
    {
      'word': 'Opportunity',
      'hint': 'Chance for success',
      'letters': ['O', 'P', 'P', 'O', 'R', 'T', 'U', 'N'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'International',
      'hint': 'Between nations',
      'letters': ['I', 'N', 'T', 'E', 'R', 'N', 'A', 'T'],
      'category': 'Politics',
      'difficulty': 'Hard'
    },
    {
      'word': 'Understanding',
      'hint': 'Comprehension',
      'letters': ['U', 'N', 'D', 'E', 'R', 'S', 'T', 'A'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Relationship',
      'hint': 'Connection between people',
      'letters': ['R', 'E', 'L', 'A', 'T', 'I', 'O', 'N'],
      'category': 'Abstract',
      'difficulty': 'Hard'
    },
    {
      'word': 'Congratulations',
      'hint': 'Expression of praise',
      'letters': ['C', 'O', 'N', 'G', 'R', 'A', 'T', 'S'],
      'category': 'Greetings',
      'difficulty': 'Hard'
    }
  ];

  // ========== SENTENCE BUILDER GAME (100 ejercicios) ==========
  static final List<Map<String, dynamic>> sentenceBuilder = [
    // Ejercicios 1-15 (originales)
    {
      'sentence': 'I like to eat apples',
      'hint': 'Expressing preference for fruit',
      'words': ['I', 'like', 'to', 'eat', 'apples'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'She is reading a book',
      'hint': 'Describing an ongoing activity',
      'words': ['She', 'is', 'reading', 'a', 'book'],
      'category': 'Activities',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'We are learning English',
      'hint': 'Talking about current studies',
      'words': ['We', 'are', 'learning', 'English'],
      'category': 'Education',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'The cat is sleeping',
      'hint': 'Describing an animal\'s activity',
      'words': ['The', 'cat', 'is', 'sleeping'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'My favorite color is blue',
      'hint': 'Expressing color preference',
      'words': ['My', 'favorite', 'color', 'is', 'blue'],
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'He plays soccer every day',
      'hint': 'Talking about daily activities',
      'words': ['He', 'plays', 'soccer', 'every', 'day'],
      'category': 'Sports',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'They are going to school',
      'hint': 'Describing movement to a place',
      'words': ['They', 'are', 'going', 'to', 'school'],
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'I have two brothers',
      'hint': 'Talking about family members',
      'words': ['I', 'have', 'two', 'brothers'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'The sun is very hot',
      'hint': 'Describing weather or temperature',
      'words': ['The', 'sun', 'is', 'very', 'hot'],
      'category': 'Weather',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'We drink water every day',
      'hint': 'Talking about daily habits',
      'words': ['We', 'drink', 'water', 'every', 'day'],
      'category': 'Habits',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She speaks three languages fluently',
      'hint': 'Describing language abilities',
      'words': ['She', 'speaks', 'three', 'languages', 'fluently'],
      'category': 'Abilities',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'My grandfather was a famous doctor',
      'hint': 'Talking about family professions',
      'words': ['My', 'grandfather', 'was', 'a', 'famous', 'doctor'],
      'category': 'Family & Professions',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'The weather is getting colder every year',
      'hint': 'Describing climate change',
      'words': ['The', 'weather', 'is', 'getting', 'colder', 'every', 'year'],
      'category': 'Environment',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'Learning English opens many opportunities',
      'hint': 'Discussing benefits of education',
      'words': ['Learning', 'English', 'opens', 'many', 'opportunities'],
      'category': 'Education',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'They have been working here since 2010',
      'hint': 'Describing duration of employment',
      'words': ['They', 'have', 'been', 'working', 'here', 'since', '2010'],
      'category': 'Work',
      'difficulty': 'Hard'
    },
    // Easy sentences (30 más)
    {
      'sentence': 'I am a student',
      'hint': 'Introducing yourself',
      'words': ['I', 'am', 'a', 'student'],
      'category': 'Introduction',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'You are my friend',
      'hint': 'Talking about friendship',
      'words': ['You', 'are', 'my', 'friend'],
      'category': 'Relationships',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'This is a book',
      'hint': 'Identifying an object',
      'words': ['This', 'is', 'a', 'book'],
      'category': 'Objects',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'That is a car',
      'hint': 'Pointing to something',
      'words': ['That', 'is', 'a', 'car'],
      'category': 'Vehicles',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'It is a dog',
      'hint': 'Identifying an animal',
      'words': ['It', 'is', 'a', 'dog'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'We are happy',
      'hint': 'Describing feelings',
      'words': ['We', 'are', 'happy'],
      'category': 'Emotions',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'They are tired',
      'hint': 'Describing how people feel',
      'words': ['They', 'are', 'tired'],
      'category': 'Emotions',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'I have a pen',
      'hint': 'Talking about possessions',
      'words': ['I', 'have', 'a', 'pen'],
      'category': 'Objects',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'She has a cat',
      'hint': 'Describing someone\'s pet',
      'words': ['She', 'has', 'a', 'cat'],
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'He has a bike',
      'hint': 'Talking about possessions',
      'words': ['He', 'has', 'a', 'bike'],
      'category': 'Vehicles',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'I like pizza',
      'hint': 'Expressing food preference',
      'words': ['I', 'like', 'pizza'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'She likes music',
      'hint': 'Talking about interests',
      'words': ['She', 'likes', 'music'],
      'category': 'Hobbies',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'He likes sports',
      'hint': 'Talking about hobbies',
      'words': ['He', 'likes', 'sports'],
      'category': 'Sports',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'We like movies',
      'hint': 'Talking about group preferences',
      'words': ['We', 'like', 'movies'],
      'category': 'Entertainment',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'They like games',
      'hint': 'Describing preferences',
      'words': ['They', 'like', 'games'],
      'category': 'Entertainment',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'I want water',
      'hint': 'Expressing a desire',
      'words': ['I', 'want', 'water'],
      'category': 'Needs',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'She wants coffee',
      'hint': 'Talking about someone\'s desire',
      'words': ['She', 'wants', 'coffee'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'He wants tea',
      'hint': 'Expressing preference',
      'words': ['He', 'wants', 'tea'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'The sky is blue',
      'hint': 'Describing the sky',
      'words': ['The', 'sky', 'is', 'blue'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'The grass is green',
      'hint': 'Describing nature',
      'words': ['The', 'grass', 'is', 'green'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'The flower is red',
      'hint': 'Describing a flower',
      'words': ['The', 'flower', 'is', 'red'],
      'category': 'Nature',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'I go to school',
      'hint': 'Talking about daily routine',
      'words': ['I', 'go', 'to', 'school'],
      'category': 'Daily Routine',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'She goes to work',
      'hint': 'Describing someone\'s routine',
      'words': ['She', 'goes', 'to', 'work'],
      'category': 'Daily Routine',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'He goes to the park',
      'hint': 'Talking about places',
      'words': ['He', 'goes', 'to', 'the', 'park'],
      'category': 'Places',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'We go to the beach',
      'hint': 'Talking about vacation',
      'words': ['We', 'go', 'to', 'the', 'beach'],
      'category': 'Vacation',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'They go to the store',
      'hint': 'Describing an activity',
      'words': ['They', 'go', 'to', 'the', 'store'],
      'category': 'Shopping',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'I eat breakfast',
      'hint': 'Talking about meals',
      'words': ['I', 'eat', 'breakfast'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'She eats lunch',
      'hint': 'Describing meals',
      'words': ['She', 'eats', 'lunch'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'He eats dinner',
      'hint': 'Talking about meals',
      'words': ['He', 'eats', 'dinner'],
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'sentence': 'The baby sleeps',
      'hint': 'Describing an action',
      'words': ['The', 'baby', 'sleeps'],
      'category': 'Actions',
      'difficulty': 'Easy'
    },
    // Medium sentences (30 más)
    {
      'sentence': 'I am reading a book',
      'hint': 'Describing current activity',
      'words': ['I', 'am', 'reading', 'a', 'book'],
      'category': 'Activities',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She is writing a letter',
      'hint': 'Describing an action',
      'words': ['She', 'is', 'writing', 'a', 'letter'],
      'category': 'Activities',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'He is cooking dinner',
      'hint': 'Talking about cooking',
      'words': ['He', 'is', 'cooking', 'dinner'],
      'category': 'Food',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'They are playing football',
      'hint': 'Describing sports activity',
      'words': ['They', 'are', 'playing', 'football'],
      'category': 'Sports',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'We are watching TV',
      'hint': 'Talking about entertainment',
      'words': ['We', 'are', 'watching', 'TV'],
      'category': 'Entertainment',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'I have a big house',
      'hint': 'Describing possessions',
      'words': ['I', 'have', 'a', 'big', 'house'],
      'category': 'Home',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She has a new car',
      'hint': 'Talking about new things',
      'words': ['She', 'has', 'a', 'new', 'car'],
      'category': 'Possessions',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'He has three brothers',
      'hint': 'Describing family',
      'words': ['He', 'has', 'three', 'brothers'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'They have two dogs',
      'hint': 'Talking about pets',
      'words': ['They', 'have', 'two', 'dogs'],
      'category': 'Animals',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'I like to play guitar',
      'hint': 'Expressing musical interests',
      'words': ['I', 'like', 'to', 'play', 'guitar'],
      'category': 'Music',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She likes to dance',
      'hint': 'Talking about hobbies',
      'words': ['She', 'likes', 'to', 'dance'],
      'category': 'Hobbies',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'He likes to swim',
      'hint': 'Describing activities',
      'words': ['He', 'likes', 'to', 'swim'],
      'category': 'Sports',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'We like to travel',
      'hint': 'Talking about travel preferences',
      'words': ['We', 'like', 'to', 'travel'],
      'category': 'Travel',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'They like to read',
      'hint': 'Describing hobbies',
      'words': ['They', 'like', 'to', 'read'],
      'category': 'Hobbies',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'I need to study',
      'hint': 'Expressing necessity',
      'words': ['I', 'need', 'to', 'study'],
      'category': 'Education',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She needs to rest',
      'hint': 'Talking about needs',
      'words': ['She', 'needs', 'to', 'rest'],
      'category': 'Health',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'He needs to work',
      'hint': 'Describing obligations',
      'words': ['He', 'needs', 'to', 'work'],
      'category': 'Work',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'It is raining outside',
      'hint': 'Describing weather',
      'words': ['It', 'is', 'raining', 'outside'],
      'category': 'Weather',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'The sun is shining',
      'hint': 'Talking about weather',
      'words': ['The', 'sun', 'is', 'shining'],
      'category': 'Weather',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'The wind is strong',
      'hint': 'Describing weather',
      'words': ['The', 'wind', 'is', 'strong'],
      'category': 'Weather',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'I went to the cinema',
      'hint': 'Talking about past activity',
      'words': ['I', 'went', 'to', 'the', 'cinema'],
      'category': 'Entertainment',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She visited her grandmother',
      'hint': 'Describing past action',
      'words': ['She', 'visited', 'her', 'grandmother'],
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'He bought a new phone',
      'hint': 'Talking about purchases',
      'words': ['He', 'bought', 'a', 'new', 'phone'],
      'category': 'Shopping',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'We watched a movie',
      'hint': 'Describing past activity',
      'words': ['We', 'watched', 'a', 'movie'],
      'category': 'Entertainment',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'They played tennis',
      'hint': 'Talking about sports',
      'words': ['They', 'played', 'tennis'],
      'category': 'Sports',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'I will call you tomorrow',
      'hint': 'Making a promise',
      'words': ['I', 'will', 'call', 'you', 'tomorrow'],
      'category': 'Communication',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'She will arrive soon',
      'hint': 'Talking about future',
      'words': ['She', 'will', 'arrive', 'soon'],
      'category': 'Time',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'He will help us',
      'hint': 'Offering assistance',
      'words': ['He', 'will', 'help', 'us'],
      'category': 'Actions',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'We will travel to Paris',
      'hint': 'Future plans',
      'words': ['We', 'will', 'travel', 'to', 'Paris'],
      'category': 'Travel',
      'difficulty': 'Medium'
    },
    {
      'sentence': 'They will come later',
      'hint': 'Talking about future',
      'words': ['They', 'will', 'come', 'later'],
      'category': 'Time',
      'difficulty': 'Medium'
    },
    // Hard sentences (25 más)
    {
      'sentence': 'I have been studying all day',
      'hint': 'Describing continuous action',
      'words': ['I', 'have', 'been', 'studying', 'all', 'day'],
      'category': 'Education',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'She has been working here for five years',
      'hint': 'Talking about duration',
      'words': ['She', 'has', 'been', 'working', 'here', 'for', 'five', 'years'],
      'category': 'Work',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'They have been waiting since morning',
      'hint': 'Describing waiting time',
      'words': ['They', 'have', 'been', 'waiting', 'since', 'morning'],
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'If it rains, we will stay home',
      'hint': 'Conditional statement',
      'words': ['If', 'it', 'rains', 'we', 'will', 'stay', 'home'],
      'category': 'Weather',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'When I arrived, they were leaving',
      'hint': 'Describing simultaneous actions',
      'words': ['When', 'I', 'arrived', 'they', 'were', 'leaving'],
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'She said that she was tired',
      'hint': 'Reported speech',
      'words': ['She', 'said', 'that', 'she', 'was', 'tired'],
      'category': 'Communication',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'He asked where the station was',
      'hint': 'Asking for directions',
      'words': ['He', 'asked', 'where', 'the', 'station', 'was'],
      'category': 'Travel',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'I wonder what happened',
      'hint': 'Expressing curiosity',
      'words': ['I', 'wonder', 'what', 'happened'],
      'category': 'Thoughts',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'The movie that we watched was great',
      'hint': 'Describing a movie',
      'words': ['The', 'movie', 'that', 'we', 'watched', 'was', 'great'],
      'category': 'Entertainment',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'This is the best restaurant in town',
      'hint': 'Giving an opinion',
      'words': ['This', 'is', 'the', 'best', 'restaurant', 'in', 'town'],
      'category': 'Opinions',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'She speaks English better than me',
      'hint': 'Making comparisons',
      'words': ['She', 'speaks', 'English', 'better', 'than', 'me'],
      'category': 'Comparisons',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'He runs as fast as his brother',
      'hint': 'Comparing abilities',
      'words': ['He', 'runs', 'as', 'fast', 'as', 'his', 'brother'],
      'category': 'Comparisons',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'I would like to visit Japan someday',
      'hint': 'Expressing wishes',
      'words': ['I', 'would', 'like', 'to', 'visit', 'Japan', 'someday'],
      'category': 'Travel',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'She could play piano when she was five',
      'hint': 'Talking about past ability',
      'words': ['She', 'could', 'play', 'piano', 'when', 'she', 'was', 'five'],
      'category': 'Abilities',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'You should eat more vegetables',
      'hint': 'Giving advice',
      'words': ['You', 'should', 'eat', 'more', 'vegetables'],
      'category': 'Health',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'We must finish this project today',
      'hint': 'Expressing necessity',
      'words': ['We', 'must', 'finish', 'this', 'project', 'today'],
      'category': 'Work',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'They might come to the party',
      'hint': 'Expressing possibility',
      'words': ['They', 'might', 'come', 'to', 'the', 'party'],
      'category': 'Events',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'I used to live in New York',
      'hint': 'Talking about past habits',
      'words': ['I', 'used', 'to', 'live', 'in', 'New', 'York'],
      'category': 'Past Life',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'She is used to waking up early',
      'hint': 'Describing habits',
      'words': ['She', 'is', 'used', 'to', 'waking', 'up', 'early'],
      'category': 'Habits',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'Despite the rain, we went out',
      'hint': 'Contrasting ideas',
      'words': ['Despite', 'the', 'rain', 'we', 'went', 'out'],
      'category': 'Weather',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'I will call you as soon as I arrive',
      'hint': 'Making a promise with condition',
      'words': ['I', 'will', 'call', 'you', 'as', 'soon', 'as', 'I', 'arrive'],
      'category': 'Communication',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'She finished her homework before dinner',
      'hint': 'Ordering events',
      'words': ['She', 'finished', 'her', 'homework', 'before', 'dinner'],
      'category': 'Daily Routine',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'The book that you recommended was excellent',
      'hint': 'Giving feedback',
      'words': ['The', 'book', 'that', 'you', 'recommended', 'was', 'excellent'],
      'category': 'Books',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'I wish I could travel more',
      'hint': 'Expressing desires',
      'words': ['I', 'wish', 'I', 'could', 'travel', 'more'],
      'category': 'Travel',
      'difficulty': 'Hard'
    },
    {
      'sentence': 'If I had more time, I would learn piano',
      'hint': 'Hypothetical situation',
      'words': ['If', 'I', 'had', 'more', 'time', 'I', 'would', 'learn', 'piano'],
      'category': 'Hypothetical',
      'difficulty': 'Hard'
    }
  ];

  // ========== LISTENING PRACTICE GAME (100 ejercicios) ==========
  static final List<Map<String, dynamic>> listeningPractice = [
    // Ejercicios 1-15 (originales)
    {
      'question': 'Which word means "good morning"?',
      'options': ['Buenos días', 'Buenas noches', 'Buenas tardes', 'Hola'],
      'correct': 0,
      'audioText': 'good morning',
      'category': 'Greetings',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "five"',
      'options': ['5', '7', '2', '9'],
      'correct': 0,
      'audioText': 'five',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which is the color "red"?',
      'options': ['Rojo', 'Azul', 'Verde', 'Amarillo'],
      'correct': 0,
      'audioText': 'red',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Select the correct family member: "mother"',
      'options': ['Madre', 'Padre', 'Hermano', 'Hermana'],
      'correct': 0,
      'audioText': 'mother',
      'category': 'Family',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal says "woof"?',
      'options': ['Perro', 'Gato', 'Pájaro', 'Pez'],
      'correct': 0,
      'audioText': 'dog',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the word: "house"',
      'options': ['Casa', 'Escuela', 'Hospital', 'Tienda'],
      'correct': 0,
      'audioText': 'house',
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which word means "thank you"?',
      'options': ['Gracias', 'Por favor', 'De nada', 'Lo siento'],
      'correct': 0,
      'audioText': 'thank you',
      'category': 'Politeness',
      'difficulty': 'Medium'
    },
    {
      'question': 'Select the number: "twelve"',
      'options': ['12', '11', '13', '14'],
      'correct': 0,
      'audioText': 'twelve',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the color: "blue"',
      'options': ['Azul', 'Rojo', 'Verde', 'Amarillo'],
      'correct': 0,
      'audioText': 'blue',
      'category': 'Colors',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which is "water" in Spanish?',
      'options': ['Agua', 'Leche', 'Jugo', 'Café'],
      'correct': 0,
      'audioText': 'water',
      'category': 'Food & Drinks',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the sentence: "How are you feeling today?"',
      'options': ['¿Cómo te sientes hoy?', '¿Qué estás haciendo?', '¿Dónde vives?', '¿Cuántos años tienes?'],
      'correct': 0,
      'audioText': 'How are you feeling today?',
      'category': 'Conversation',
      'difficulty': 'Hard'
    },
    {
      'question': 'Which means "I don\'t understand"?',
      'options': ['No entiendo', 'No sé', 'No quiero', 'No puedo'],
      'correct': 0,
      'audioText': 'I don\'t understand',
      'category': 'Communication',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the time: "quarter past three"',
      'options': ['3:15', '3:30', '3:45', '3:00'],
      'correct': 0,
      'audioText': 'quarter past three',
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'question': 'Which is the correct response to "Nice to meet you"?',
      'options': ['Nice to meet you too', 'Thank you', 'Goodbye', 'I\'m fine'],
      'correct': 0,
      'audioText': 'Nice to meet you',
      'category': 'Greetings',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the question: "What do you do for a living?"',
      'options': ['¿A qué te dedicas?', '¿Dónde trabajas?', '¿Qué estudias?', '¿Cuál es tu profesión?'],
      'correct': 0,
      'audioText': 'What do you do for a living?',
      'category': 'Conversation',
      'difficulty': 'Hard'
    },
    // Easy (30 más)
    {
      'question': 'Listen to the number: "one"',
      'options': ['1', '2', '3', '4'],
      'correct': 0,
      'audioText': 'one',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "two"',
      'options': ['2', '1', '3', '4'],
      'correct': 0,
      'audioText': 'two',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "three"',
      'options': ['3', '2', '4', '5'],
      'correct': 0,
      'audioText': 'three',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "four"',
      'options': ['4', '3', '5', '6'],
      'correct': 0,
      'audioText': 'four',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "six"',
      'options': ['6', '5', '7', '8'],
      'correct': 0,
      'audioText': 'six',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "seven"',
      'options': ['7', '6', '8', '9'],
      'correct': 0,
      'audioText': 'seven',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "eight"',
      'options': ['8', '7', '9', '10'],
      'correct': 0,
      'audioText': 'eight',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "nine"',
      'options': ['9', '8', '10', '11'],
      'correct': 0,
      'audioText': 'nine',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Listen to the number: "ten"',
      'options': ['10', '9', '11', '12'],
      'correct': 0,
      'audioText': 'ten',
      'category': 'Numbers',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "green"?',
      'options': ['Verde', 'Rojo', 'Azul', 'Amarillo'],
      'correct': 0,
      'audioText': 'green',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "yellow"?',
      'options': ['Amarillo', 'Verde', 'Rojo', 'Azul'],
      'correct': 0,
      'audioText': 'yellow',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "purple"?',
      'options': ['Morado', 'Rojo', 'Azul', 'Verde'],
      'correct': 0,
      'audioText': 'purple',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "orange"?',
      'options': ['Naranja', 'Rojo', 'Amarillo', 'Marrón'],
      'correct': 0,
      'audioText': 'orange',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "brown"?',
      'options': ['Marrón', 'Negro', 'Gris', 'Blanco'],
      'correct': 0,
      'audioText': 'brown',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "black"?',
      'options': ['Negro', 'Blanco', 'Gris', 'Marrón'],
      'correct': 0,
      'audioText': 'black',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which color is "white"?',
      'options': ['Blanco', 'Negro', 'Gris', 'Beige'],
      'correct': 0,
      'audioText': 'white',
      'category': 'Colors',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal is "cat"?',
      'options': ['Gato', 'Perro', 'Pájaro', 'Pez'],
      'correct': 0,
      'audioText': 'cat',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal is "bird"?',
      'options': ['Pájaro', 'Gato', 'Perro', 'Pez'],
      'correct': 0,
      'audioText': 'bird',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal is "fish"?',
      'options': ['Pez', 'Gato', 'Perro', 'Pájaro'],
      'correct': 0,
      'audioText': 'fish',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal is "horse"?',
      'options': ['Caballo', 'Vaca', 'Cerdo', 'Oveja'],
      'correct': 0,
      'audioText': 'horse',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal is "cow"?',
      'options': ['Vaca', 'Caballo', 'Cerdo', 'Oveja'],
      'correct': 0,
      'audioText': 'cow',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which animal is "pig"?',
      'options': ['Cerdo', 'Vaca', 'Caballo', 'Oveja'],
      'correct': 0,
      'audioText': 'pig',
      'category': 'Animals',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which fruit is "apple"?',
      'options': ['Manzana', 'Naranja', 'Plátano', 'Uva'],
      'correct': 0,
      'audioText': 'apple',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which fruit is "banana"?',
      'options': ['Plátano', 'Manzana', 'Naranja', 'Uva'],
      'correct': 0,
      'audioText': 'banana',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which fruit is "orange"?',
      'options': ['Naranja', 'Manzana', 'Plátano', 'Uva'],
      'correct': 0,
      'audioText': 'orange',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which fruit is "grape"?',
      'options': ['Uva', 'Manzana', 'Naranja', 'Plátano'],
      'correct': 0,
      'audioText': 'grape',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which food is "bread"?',
      'options': ['Pan', 'Queso', 'Leche', 'Huevo'],
      'correct': 0,
      'audioText': 'bread',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which food is "cheese"?',
      'options': ['Queso', 'Pan', 'Leche', 'Huevo'],
      'correct': 0,
      'audioText': 'cheese',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which food is "egg"?',
      'options': ['Huevo', 'Pan', 'Queso', 'Leche'],
      'correct': 0,
      'audioText': 'egg',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which food is "milk"?',
      'options': ['Leche', 'Agua', 'Jugo', 'Café'],
      'correct': 0,
      'audioText': 'milk',
      'category': 'Food',
      'difficulty': 'Easy'
    },
    // Medium (30 más)
    {
      'question': 'Listen to the word: "brother"',
      'options': ['Hermano', 'Hermana', 'Padre', 'Madre'],
      'correct': 0,
      'audioText': 'brother',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "sister"',
      'options': ['Hermana', 'Hermano', 'Madre', 'Padre'],
      'correct': 0,
      'audioText': 'sister',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "father"',
      'options': ['Padre', 'Madre', 'Hermano', 'Hermana'],
      'correct': 0,
      'audioText': 'father',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "grandmother"',
      'options': ['Abuela', 'Abuelo', 'Tía', 'Tío'],
      'correct': 0,
      'audioText': 'grandmother',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "grandfather"',
      'options': ['Abuelo', 'Abuela', 'Tío', 'Tía'],
      'correct': 0,
      'audioText': 'grandfather',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "uncle"',
      'options': ['Tío', 'Tía', 'Primo', 'Prima'],
      'correct': 0,
      'audioText': 'uncle',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "aunt"',
      'options': ['Tía', 'Tío', 'Prima', 'Primo'],
      'correct': 0,
      'audioText': 'aunt',
      'category': 'Family',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "eleven"',
      'options': ['11', '12', '13', '14'],
      'correct': 0,
      'audioText': 'eleven',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "thirteen"',
      'options': ['13', '14', '15', '16'],
      'correct': 0,
      'audioText': 'thirteen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "fourteen"',
      'options': ['14', '13', '15', '16'],
      'correct': 0,
      'audioText': 'fourteen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "fifteen"',
      'options': ['15', '14', '16', '17'],
      'correct': 0,
      'audioText': 'fifteen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "sixteen"',
      'options': ['16', '15', '17', '18'],
      'correct': 0,
      'audioText': 'sixteen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "seventeen"',
      'options': ['17', '16', '18', '19'],
      'correct': 0,
      'audioText': 'seventeen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "eighteen"',
      'options': ['18', '17', '19', '20'],
      'correct': 0,
      'audioText': 'eighteen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "nineteen"',
      'options': ['19', '18', '20', '21'],
      'correct': 0,
      'audioText': 'nineteen',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the number: "twenty"',
      'options': ['20', '19', '21', '22'],
      'correct': 0,
      'audioText': 'twenty',
      'category': 'Numbers',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which means "goodbye"?',
      'options': ['Adiós', 'Hola', 'Gracias', 'Por favor'],
      'correct': 0,
      'audioText': 'goodbye',
      'category': 'Greetings',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which means "please"?',
      'options': ['Por favor', 'Gracias', 'De nada', 'Lo siento'],
      'correct': 0,
      'audioText': 'please',
      'category': 'Politeness',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which means "you\'re welcome"?',
      'options': ['De nada', 'Gracias', 'Por favor', 'Lo siento'],
      'correct': 0,
      'audioText': 'you\'re welcome',
      'category': 'Politeness',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which means "sorry"?',
      'options': ['Lo siento', 'Gracias', 'Por favor', 'De nada'],
      'correct': 0,
      'audioText': 'sorry',
      'category': 'Politeness',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "teacher"',
      'options': ['Maestro', 'Estudiante', 'Doctor', 'Enfermero'],
      'correct': 0,
      'audioText': 'teacher',
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "doctor"',
      'options': ['Doctor', 'Maestro', 'Abogado', 'Ingeniero'],
      'correct': 0,
      'audioText': 'doctor',
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "nurse"',
      'options': ['Enfermero', 'Doctor', 'Maestro', 'Policía'],
      'correct': 0,
      'audioText': 'nurse',
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "police"',
      'options': ['Policía', 'Bombero', 'Doctor', 'Maestro'],
      'correct': 0,
      'audioText': 'police',
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "firefighter"',
      'options': ['Bombero', 'Policía', 'Doctor', 'Maestro'],
      'correct': 0,
      'audioText': 'firefighter',
      'category': 'Professions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "restaurant"',
      'options': ['Restaurante', 'Hospital', 'Escuela', 'Biblioteca'],
      'correct': 0,
      'audioText': 'restaurant',
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "library"',
      'options': ['Biblioteca', 'Librería', 'Escuela', 'Hospital'],
      'correct': 0,
      'audioText': 'library',
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "airport"',
      'options': ['Aeropuerto', 'Estación', 'Puerto', 'Terminal'],
      'correct': 0,
      'audioText': 'airport',
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "beach"',
      'options': ['Playa', 'Montaña', 'Lago', 'Río'],
      'correct': 0,
      'audioText': 'beach',
      'category': 'Places',
      'difficulty': 'Medium'
    },
    {
      'question': 'Listen to the word: "mountain"',
      'options': ['Montaña', 'Playa', 'Valle', 'Colina'],
      'correct': 0,
      'audioText': 'mountain',
      'category': 'Places',
      'difficulty': 'Medium'
    },
    // Hard (25 más)
    {
      'question': 'Listen to the time: "half past two"',
      'options': ['2:30', '2:15', '2:45', '2:00'],
      'correct': 0,
      'audioText': 'half past two',
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the time: "quarter to four"',
      'options': ['3:45', '4:15', '4:45', '3:15'],
      'correct': 0,
      'audioText': 'quarter to four',
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the time: "ten past five"',
      'options': ['5:10', '5:05', '5:15', '5:20'],
      'correct': 0,
      'audioText': 'ten past five',
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the time: "twenty to six"',
      'options': ['5:40', '5:20', '6:20', '6:40'],
      'correct': 0,
      'audioText': 'twenty to six',
      'category': 'Time',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the sentence: "What time is it?"',
      'options': ['¿Qué hora es?', '¿Dónde estás?', '¿Cómo estás?', '¿Qué haces?'],
      'correct': 0,
      'audioText': 'What time is it?',
      'category': 'Questions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the sentence: "Where are you from?"',
      'options': ['¿De dónde eres?', '¿Cómo te llamas?', '¿Cuántos años tienes?', '¿Dónde vives?'],
      'correct': 0,
      'audioText': 'Where are you from?',
      'category': 'Questions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the sentence: "How old are you?"',
      'options': ['¿Cuántos años tienes?', '¿Cómo te llamas?', '¿De dónde eres?', '¿Dónde vives?'],
      'correct': 0,
      'audioText': 'How old are you?',
      'category': 'Questions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the sentence: "What is your name?"',
      'options': ['¿Cómo te llamas?', '¿De dónde eres?', '¿Cuántos años tienes?', '¿Dónde vives?'],
      'correct': 0,
      'audioText': 'What is your name?',
      'category': 'Questions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the sentence: "Can you help me?"',
      'options': ['¿Puedes ayudarme?', '¿Puedo ayudarte?', '¿Necesitas ayuda?', '¿Quieres ayuda?'],
      'correct': 0,
      'audioText': 'Can you help me?',
      'category': 'Requests',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the sentence: "I would like a coffee"',
      'options': ['Quisiera un café', 'Quiero un té', 'Necesito agua', 'Me gusta el jugo'],
      'correct': 0,
      'audioText': 'I would like a coffee',
      'category': 'Orders',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the question: "How much does it cost?"',
      'options': ['¿Cuánto cuesta?', '¿Qué es?', '¿Dónde está?', '¿Quién es?'],
      'correct': 0,
      'audioText': 'How much does it cost?',
      'category': 'Shopping',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the question: "Where is the bathroom?"',
      'options': ['¿Dónde está el baño?', '¿Dónde está la salida?', '¿Dónde está la entrada?', '¿Dónde está la cocina?'],
      'correct': 0,
      'audioText': 'Where is the bathroom?',
      'category': 'Questions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the weather: "It is raining"',
      'options': ['Está lloviendo', 'Está nevando', 'Hace sol', 'Está nublado'],
      'correct': 0,
      'audioText': 'It is raining',
      'category': 'Weather',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the weather: "It is sunny"',
      'options': ['Hace sol', 'Está lloviendo', 'Está nublado', 'Hace viento'],
      'correct': 0,
      'audioText': 'It is sunny',
      'category': 'Weather',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the weather: "It is cold"',
      'options': ['Hace frío', 'Hace calor', 'Está lloviendo', 'Está nevando'],
      'correct': 0,
      'audioText': 'It is cold',
      'category': 'Weather',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the weather: "It is hot"',
      'options': ['Hace calor', 'Hace frío', 'Está lloviendo', 'Está nevando'],
      'correct': 0,
      'audioText': 'It is hot',
      'category': 'Weather',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the instruction: "Turn left"',
      'options': ['Gira a la izquierda', 'Gira a la derecha', 'Sigue derecho', 'Detente'],
      'correct': 0,
      'audioText': 'Turn left',
      'category': 'Directions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the instruction: "Go straight"',
      'options': ['Sigue derecho', 'Gira a la izquierda', 'Gira a la derecha', 'Da la vuelta'],
      'correct': 0,
      'audioText': 'Go straight',
      'category': 'Directions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the feeling: "I am happy"',
      'options': ['Estoy feliz', 'Estoy triste', 'Estoy cansado', 'Estoy enojado'],
      'correct': 0,
      'audioText': 'I am happy',
      'category': 'Emotions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the feeling: "I am tired"',
      'options': ['Estoy cansado', 'Estoy feliz', 'Estoy triste', 'Tengo hambre'],
      'correct': 0,
      'audioText': 'I am tired',
      'category': 'Emotions',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the feeling: "I am hungry"',
      'options': ['Tengo hambre', 'Tengo sed', 'Tengo sueño', 'Tengo miedo'],
      'correct': 0,
      'audioText': 'I am hungry',
      'category': 'Needs',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the feeling: "I am thirsty"',
      'options': ['Tengo sed', 'Tengo hambre', 'Tengo sueño', 'Tengo frío'],
      'correct': 0,
      'audioText': 'I am thirsty',
      'category': 'Needs',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the statement: "I have two brothers"',
      'options': ['Tengo dos hermanos', 'Tengo dos hermanas', 'Tengo un hermano', 'Tengo una hermana'],
      'correct': 0,
      'audioText': 'I have two brothers',
      'category': 'Family',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the statement: "She works in a hospital"',
      'options': ['Ella trabaja en un hospital', 'Ella trabaja en una escuela', 'Ella trabaja en una oficina', 'Ella trabaja en una tienda'],
      'correct': 0,
      'audioText': 'She works in a hospital',
      'category': 'Work',
      'difficulty': 'Hard'
    },
    {
      'question': 'Listen to the statement: "They live in New York"',
      'options': ['Ellos viven en Nueva York', 'Ellos viven en Londres', 'Ellos viven en París', 'Ellos viven en Madrid'],
      'correct': 0,
      'audioText': 'They live in New York',
      'category': 'Places',
      'difficulty': 'Hard'
    }
  ];

  // ========== MEMORY MATCH GAME (EXTRA) ==========
  static final List<Map<String, dynamic>> memoryMatchPairs = [
    // Originales
    {
      'english': 'Apple',
      'spanish': 'Manzana',
      'image': '🍎',
      'category': 'Food'
    },
    {
      'english': 'Dog',
      'spanish': 'Perro',
      'image': '🐕',
      'category': 'Animals'
    },
    {
      'english': 'House',
      'spanish': 'Casa',
      'image': '🏠',
      'category': 'Places'
    },
    {
      'english': 'Book',
      'spanish': 'Libro',
      'image': '📚',
      'category': 'Objects'
    },
    {
      'english': 'Water',
      'spanish': 'Agua',
      'image': '💧',
      'category': 'Nature'
    },
    {
      'english': 'Teacher',
      'spanish': 'Maestro',
      'image': '👨‍🏫',
      'category': 'Professions'
    },
    {
      'english': 'Red',
      'spanish': 'Rojo',
      'image': '🔴',
      'category': 'Colors'
    },
    {
      'english': 'Run',
      'spanish': 'Correr',
      'image': '🏃',
      'category': 'Verbs'
    },
    // Nuevos
    {
      'english': 'Cat',
      'spanish': 'Gato',
      'image': '🐈',
      'category': 'Animals'
    },
    {
      'english': 'Bird',
      'spanish': 'Pájaro',
      'image': '🐦',
      'category': 'Animals'
    },
    {
      'english': 'Car',
      'spanish': 'Coche',
      'image': '🚗',
      'category': 'Vehicles'
    },
    {
      'english': 'Bus',
      'spanish': 'Autobús',
      'image': '🚌',
      'category': 'Vehicles'
    },
    {
      'english': 'Blue',
      'spanish': 'Azul',
      'image': '🔵',
      'category': 'Colors'
    },
    {
      'english': 'Green',
      'spanish': 'Verde',
      'image': '🟢',
      'category': 'Colors'
    },
    {
      'english': 'Eat',
      'spanish': 'Comer',
      'image': '🍽️',
      'category': 'Verbs'
    },
    {
      'english': 'Sleep',
      'spanish': 'Dormir',
      'image': '😴',
      'category': 'Verbs'
    },
    {
      'english': 'School',
      'spanish': 'Escuela',
      'image': '🏫',
      'category': 'Places'
    },
    {
      'english': 'Hospital',
      'spanish': 'Hospital',
      'image': '🏥',
      'category': 'Places'
    },
    {
      'english': 'Bread',
      'spanish': 'Pan',
      'image': '🍞',
      'category': 'Food'
    },
    {
      'english': 'Milk',
      'spanish': 'Leche',
      'image': '🥛',
      'category': 'Food'
    }
  ];

  // ========== GRAMMAR QUIZ (EXTRA) ==========
  static final List<Map<String, dynamic>> grammarQuiz = [
    // Originales
    {
      'question': 'Complete: "I ___ from Mexico."',
      'options': ['am', 'is', 'are', 'be'],
      'correct': 0,
      'explanation': 'Use "am" with I',
      'category': 'Verb To Be',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which is correct?',
      'options': ['She goes to school', 'She go to school', 'She going to school', 'She to go school'],
      'correct': 0,
      'explanation': 'Third person singular needs -s',
      'category': 'Present Simple',
      'difficulty': 'Medium'
    },
    {
      'question': 'Complete: "They ___ watching TV right now."',
      'options': ['are', 'is', 'am', 'be'],
      'correct': 0,
      'explanation': 'Use "are" with They + present continuous',
      'category': 'Present Continuous',
      'difficulty': 'Hard'
    },
    // Nuevos
    {
      'question': 'Complete: "You ___ a student."',
      'options': ['are', 'is', 'am', 'be'],
      'correct': 0,
      'explanation': 'Use "are" with You',
      'category': 'Verb To Be',
      'difficulty': 'Easy'
    },
    {
      'question': 'Complete: "He ___ a doctor."',
      'options': ['is', 'are', 'am', 'be'],
      'correct': 0,
      'explanation': 'Use "is" with He',
      'category': 'Verb To Be',
      'difficulty': 'Easy'
    },
    {
      'question': 'Complete: "We ___ happy."',
      'options': ['are', 'is', 'am', 'be'],
      'correct': 0,
      'explanation': 'Use "are" with We',
      'category': 'Verb To Be',
      'difficulty': 'Easy'
    },
    {
      'question': 'Complete: "They ___ at home."',
      'options': ['are', 'is', 'am', 'be'],
      'correct': 0,
      'explanation': 'Use "are" with They',
      'category': 'Verb To Be',
      'difficulty': 'Easy'
    },
    {
      'question': 'Which is correct?',
      'options': ['I like pizza', 'I likes pizza', 'I liking pizza', 'I to like pizza'],
      'correct': 0,
      'explanation': 'Use base form after I',
      'category': 'Present Simple',
      'difficulty': 'Easy'
    },
    {
      'question': 'Complete: "She ___ to music."',
      'options': ['listens', 'listen', 'listening', 'to listen'],
      'correct': 0,
      'explanation': 'Third person singular needs -s',
      'category': 'Present Simple',
      'difficulty': 'Medium'
    },
    {
      'question': 'Complete: "They ___ football now."',
      'options': ['are playing', 'is playing', 'play', 'plays'],
      'correct': 0,
      'explanation': 'Present continuous with They',
      'category': 'Present Continuous',
      'difficulty': 'Medium'
    },
    {
      'question': 'Which is correct?',
      'options': ['I am reading a book', 'I reading a book', 'I read a book now', 'I am read a book'],
      'correct': 0,
      'explanation': 'Use am + -ing for present continuous',
      'category': 'Present Continuous',
      'difficulty': 'Medium'
    },
    {
      'question': 'Complete: "___ you like coffee?"',
      'options': ['Do', 'Does', 'Are', 'Is'],
      'correct': 0,
      'explanation': 'Use Do with you for questions',
      'category': 'Questions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Complete: "___ she speak English?"',
      'options': ['Does', 'Do', 'Is', 'Are'],
      'correct': 0,
      'explanation': 'Use Does with she for questions',
      'category': 'Questions',
      'difficulty': 'Medium'
    },
    {
      'question': 'Complete: "I ___ to the store yesterday."',
      'options': ['went', 'go', 'gone', 'going'],
      'correct': 0,
      'explanation': 'Use past tense for yesterday',
      'category': 'Past Simple',
      'difficulty': 'Hard'
    },
    {
      'question': 'Complete: "She ___ a new car last week."',
      'options': ['bought', 'buy', 'buys', 'buying'],
      'correct': 0,
      'explanation': 'Use past tense for last week',
      'category': 'Past Simple',
      'difficulty': 'Hard'
    }
  ];

  // ========== HELPER METHODS ==========
  
  // Método para obtener juegos por dificultad
  static List<Map<String, dynamic>> getGamesByDifficulty(
    List<Map<String, dynamic>> games, 
    String difficulty
  ) {
    return games.where((game) => game['difficulty'] == difficulty).toList();
  }

  // Método para obtener juegos por categoría
  static List<Map<String, dynamic>> getGamesByCategory(
    List<Map<String, dynamic>> games, 
    String category
  ) {
    return games.where((game) => game['category'] == category).toList();
  }

  // Método para mezclar elementos de un juego
  static List<Map<String, dynamic>> getShuffledGames(List<Map<String, dynamic>> games) {
    final shuffled = List<Map<String, dynamic>>.from(games);
    shuffled.shuffle();
    return shuffled;
  }

  // Método para obtener una pregunta aleatoria de un juego
  static Map<String, dynamic> getRandomGame(List<Map<String, dynamic>> games) {
    final random = games.toList()..shuffle();
    return random.first;
  }

  // Método para obtener estadísticas de un juego
  static Map<String, int> getGameStats(List<Map<String, dynamic>> games) {
    final stats = <String, int>{
      'total': games.length,
      'easy': games.where((g) => g['difficulty'] == 'Easy').length,
      'medium': games.where((g) => g['difficulty'] == 'Medium').length,
      'hard': games.where((g) => g['difficulty'] == 'Hard').length,
    };
    
    // Obtener categorías únicas
    final categories = games.map((g) => g['category'] as String).toSet();
    stats['categories'] = categories.length;
    
    return stats;
  }

  // Método para generar un quiz progresivo (fácil → difícil)
  static List<Map<String, dynamic>> generateProgressiveQuiz(
    List<Map<String, dynamic>> games, 
    int questions
  ) {
    final easy = getGamesByDifficulty(games, 'Easy');
    final medium = getGamesByDifficulty(games, 'Medium');
    final hard = getGamesByDifficulty(games, 'Hard');
    
    final quiz = <Map<String, dynamic>>[];
    final easyCount = (questions * 0.4).round();
    final mediumCount = (questions * 0.4).round();
    final hardCount = questions - easyCount - mediumCount;
    
    if (easy.isNotEmpty) {
      quiz.addAll(getShuffledGames(easy).take(easyCount));
    }
    if (medium.isNotEmpty) {
      quiz.addAll(getShuffledGames(medium).take(mediumCount));
    }
    if (hard.isNotEmpty) {
      quiz.addAll(getShuffledGames(hard).take(hardCount));
    }
    
    quiz.shuffle();
    return quiz;
  }

  // Método para verificar respuesta en Word Match
  static bool checkWordMatchAnswer(
    Map<String, dynamic> question, 
    int selectedIndex
  ) {
    return selectedIndex == question['correct'];
  }

  // Método para verificar respuesta en Spelling Bee
  static bool checkSpellingAnswer(
    Map<String, dynamic> question, 
    List<String> selectedLetters
  ) {
    final word = question['word'] as String;
    final userWord = selectedLetters.join('');
    return userWord.toLowerCase() == word.toLowerCase();
  }

  // Método para verificar respuesta en Sentence Builder
  static bool checkSentenceAnswer(
    Map<String, dynamic> question, 
    List<String> selectedWords
  ) {
    final sentence = question['sentence'] as String;
    final userSentence = selectedWords.join(' ');
    return userSentence == sentence;
  }

  // Método para calcular puntuación basada en dificultad
  static int calculateScore(String difficulty, bool isCorrect, int timeSeconds) {
    int baseScore = 0;
    
    switch (difficulty) {
      case 'Easy':
        baseScore = 10;
        break;
      case 'Medium':
        baseScore = 20;
        break;
      case 'Hard':
        baseScore = 30;
        break;
    }
    
    if (!isCorrect) return 0;
    
    // Bonus por velocidad (más puntos si responde más rápido)
    final timeBonus = timeSeconds < 5 ? 10 : timeSeconds < 10 ? 5 : 0;
    
    return baseScore + timeBonus;
  }

  // Método para obtener niveles desbloqueados basado en puntuación
  static List<String> getUnlockedLevels(int totalScore) {
    final levels = <String>['Easy'];
    
    if (totalScore >= 100) levels.add('Medium');
    if (totalScore >= 300) levels.add('Hard');
    if (totalScore >= 500) levels.add('Expert');
    
    return levels;
  }

  // Método para generar un reporte de progreso
  static Map<String, dynamic> generateProgressReport(
    Map<String, int> scores, 
    Map<String, int> attempts
  ) {
    final report = <String, dynamic>{};
    int totalScore = 0;
    int totalAttempts = 0;
    int correctAnswers = 0;
    
    scores.forEach((game, score) {
      totalScore += score;
      final gameAttempts = attempts[game] ?? 0;
      totalAttempts += gameAttempts;
      correctAnswers += (gameAttempts > 0) ? (score ~/ 10) : 0; // Estimación
    });
    
    final accuracy = totalAttempts > 0 
      ? (correctAnswers / totalAttempts * 100).round() 
      : 0;
    
    report['totalScore'] = totalScore;
    report['totalAttempts'] = totalAttempts;
    report['accuracy'] = accuracy;
    report['unlockedLevels'] = getUnlockedLevels(totalScore);
    
    // Determinar rango
    if (totalScore >= 500) {
      report['rank'] = 'Expert';
    } else if (totalScore >= 300) {
      report['rank'] = 'Advanced';
    } else if (totalScore >= 100) {
      report['rank'] = 'Intermediate';
    } else {
      report['rank'] = 'Beginner';
    }
    
    return report;
  }
}