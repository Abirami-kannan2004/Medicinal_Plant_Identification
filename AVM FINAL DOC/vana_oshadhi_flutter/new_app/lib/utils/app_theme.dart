// utils/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const greenDark = Color(0xFF1A3A2A);
  static const greenMid = Color(0xFF2D6A4F);
  static const greenLight = Color(0xFF52B788);
  static const greenPale = Color(0xFFD8F3DC);
  static const cream = Color(0xFFF8F4E8);
  static const amber = Color(0xFFE9850A);
  static const textDark = Color(0xFF1A2E1F);
  static const textMuted = Color(0xFF5A7A62);
  static const bgDark = Color(0xFF0F1F16);
  static const white = Colors.white;
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.greenMid,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.cream,
        textTheme: GoogleFonts.dmSansTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
          displayMedium: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
          titleLarge: GoogleFonts.dmSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
          bodyMedium: GoogleFonts.dmSans(
            fontSize: 14,
            color: AppColors.textMuted,
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.greenDark,
          foregroundColor: AppColors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.greenLight,
            foregroundColor: AppColors.greenDark,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: GoogleFonts.dmSans(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
}

class AppConstants {
  // ── Change this to your Flask API URL ──
  // Local testing  : http://localhost:5000
  // Android emu    : http://10.0.2.2:5000
  // Ngrok testing  : https://xxxx.ngrok.io
  static const String baseUrl = 'https://mammie-unvenereal-kaci.ngrok-free.dev';

  static const String predictEndpoint = '/predict';
  static const String multiPredictEndpoint = '/predict_multi';

  static const List<String> languages = ['English', 'தமிழ்', 'हिंदी'];
}

// ─────────────────────────────────────────────
//  FULL PLANT DATABASE — all 30 species
//  appearance / remedy / uses / treats / similar
// ─────────────────────────────────────────────
final Map<String, Map<String, dynamic>> plantDatabase = {
  'Abutilon Indicum': {
    'tamil': 'துத்தி',
    'hindi': 'कंघी',
    'scientific': 'Abutilon indicum',
    'appearance':
        'A soft, hairy shrub about 1–2 meters tall with broad, heart-shaped leaves. The leaves are velvety to touch, and the plant produces small yellow to orange flowers with delicate petals.',
    'remedy':
        'Take fresh leaves and wash thoroughly. Crush the leaves to extract juice. Mix the juice with a glass of water. Drink once daily.',
    'uses': ['Urinary infections', 'Fever', 'Inflammation', 'Wound healing'],
    'treats': ['Urinary tract infections', 'Fever', 'Inflammation'],
    'similar': ['Hibiscus', 'Sida'],
  },
  'Acalypha indica': {
    'tamil': 'குப்பைமேனி',
    'hindi': 'कुप्पी',
    'scientific': 'Acalypha indica',
    'appearance':
        'A small erect herb with green oval leaves and tiny greenish flowers. Commonly found in waste lands and roadside areas.',
    'remedy':
        'Take fresh leaves and wash them. Grind into paste. Apply on affected skin area. Leave for 20–30 minutes and wash.',
    'uses': ['Skin diseases', 'Wound healing', 'Eczema relief', 'Anti-itch'],
    'treats': ['Skin diseases', 'Wounds', 'Eczema', 'Itching'],
    'similar': ['Euphorbia', 'Phyllanthus'],
  },
  'Adhatoda vasica': {
    'tamil': 'ஆடாதோடை',
    'hindi': 'अडूसा',
    'scientific': 'Adhatoda vasica',
    'appearance':
        'A shrub with long, dark green leaves and white flowers with purple streaks. Leaves have a strong medicinal smell.',
    'remedy':
        'Take fresh leaves and wash them. Boil in water for 10–15 minutes. Strain the liquid. Drink warm.',
    'uses': ['Cough relief', 'Cold treatment', 'Asthma', 'Bronchitis'],
    'treats': ['Cough', 'Cold', 'Asthma', 'Bronchitis'],
    'similar': ['Justicia adhatoda', 'Malabar nut'],
  },
  'Aloe barbadensis miller': {
    'tamil': 'கற்றாழை',
    'hindi': 'घृतकुमारी',
    'scientific': 'Aloe barbadensis miller',
    'appearance':
        'A succulent plant with thick, fleshy green leaves arranged in a rosette. The leaves have serrated edges and contain a clear gel inside.',
    'remedy':
        'Cut a fresh leaf and wash it. Slice open and scoop out the gel. Apply directly on skin OR mix 1 spoon gel with water/juice. Use daily for best results.',
    'uses': [
      'Skin healing',
      'Burns treatment',
      'Digestion',
      'Constipation relief'
    ],
    'treats': ['Burns', 'Skin irritation', 'Constipation', 'Digestion issues'],
    'similar': ['Agave', 'Haworthia', 'Gasteria'],
  },
  'Alternanthera sessilis': {
    'tamil': 'பொன்னாங்கண்ணி கீரை',
    'hindi': 'मत्स्यपुच्छी',
    'scientific': 'Alternanthera sessilis',
    'appearance':
        'A low-growing leafy plant with small green leaves and soft stems. It spreads along the ground and may have tiny white flowers.',
    'remedy':
        'Collect fresh leaves and wash well. Cook as a vegetable (keerai). Consume regularly with meals. Can also be boiled and taken as soup.',
    'uses': ['Eye health', 'Anemia', 'Skin glow', 'Body cooling'],
    'treats': ['Eye disorders', 'Anemia', 'Skin problems'],
    'similar': ['Sessile joyweed', 'Dwarf copperleaf'],
  },
  'Andrographis paniculata': {
    'tamil': 'நிலவேம்பு',
    'hindi': 'कालमेघ',
    'scientific': 'Andrographis paniculata',
    'appearance':
        'A small upright herb with slender green stems and narrow leaves. It produces tiny white flowers with purple markings.',
    'remedy':
        'Take fresh leaves or dried powder. Boil in water for 10 minutes. Strain the decoction. Drink once daily (bitter taste).',
    'uses': [
      'Dengue fever',
      'Immunity boost',
      'Infection control',
      'Anti-inflammatory'
    ],
    'treats': ['Fever', 'Dengue', 'Infections', 'Immunity weakness'],
    'similar': ['Nilavembu', 'Green chiretta'],
  },
  'Azadirachta indica': {
    'tamil': 'வேப்பிலை',
    'hindi': 'नीम',
    'scientific': 'Azadirachta indica',
    'appearance':
        'A tall evergreen tree with rough bark and spreading branches. Leaves are compound, dark green, and slightly bitter in taste.',
    'remedy':
        'Take fresh neem leaves and wash well. Boil in water for 10–15 minutes. Use the water for bathing or skin washing. For internal use, chew 4–5 tender leaves in the morning.',
    'uses': ['Skin diseases', 'Acne treatment', 'Diabetes', 'Immunity boost'],
    'treats': ['Skin diseases', 'Acne', 'Infections', 'Diabetes'],
    'similar': ['Chinaberry', 'Persian lilac'],
  },
  'Boerhavia diffusa': {
    'tamil': 'முக்கரட்டை',
    'hindi': 'पुनर्नवा',
    'scientific': 'Boerhavia diffusa',
    'appearance':
        'A spreading herb with thick roots and small round leaves. It produces tiny pink flowers and grows close to the ground.',
    'remedy':
        'Take roots or leaves and wash them. Boil in water for 10–15 minutes. Strain the decoction. Drink once daily.',
    'uses': [
      'Kidney health',
      'Edema relief',
      'Liver disorders',
      'Urinary issues'
    ],
    'treats': ['Kidney problems', 'Edema', 'Liver disorders', 'Urinary issues'],
    'similar': ['Spreading hogweed'],
  },
  'Calotropis gigantea': {
    'tamil': 'எருக்கு',
    'hindi': 'आक',
    'scientific': 'Calotropis gigantea',
    'appearance':
        'A large shrub with thick, oval, gray-green leaves covered in a waxy coating. It produces clusters of star-shaped flowers that are white or lavender.',
    'remedy':
        'Take fresh leaves and wash them. Warm the leaves slightly over flame. Apply on the affected area. Leave for 20–30 minutes.',
    'uses': ['Joint pain relief', 'Swelling reduction', 'Skin conditions'],
    'treats': ['Joint pain', 'Swelling', 'Skin conditions'],
    'similar': ['Calotropis procera', 'Crown flower'],
  },
  'Canna indica': {
    'tamil': 'கல்யாண முருங்கை',
    'hindi': 'कन्ना',
    'scientific': 'Canna indica',
    'appearance':
        'A tall ornamental plant with broad, banana-like green leaves. It bears large, bright red, orange, or yellow flowers and has thick underground rhizomes.',
    'remedy':
        'Clean and peel the rhizome. Boil it in water for 10–15 minutes. Strain the liquid. Drink once daily.',
    'uses': ['Digestive health', 'Fever reduction', 'Menstrual problems'],
    'treats': ['Digestive issues', 'Fever', 'Menstrual problems'],
    'similar': ['Canna lily', 'Indian shot'],
  },
  'Cardiospermum halicacabum': {
    'tamil': 'முடக்கத்தான் கீரை',
    'hindi': 'कनफटा',
    'scientific': 'Cardiospermum halicacabum',
    'appearance':
        'A delicate climbing herb with thin stems and deeply lobed green leaves. It produces small white flowers and balloon-like green seed pods.',
    'remedy':
        'Collect fresh leaves and wash thoroughly. Grind into paste or cook as keerai. Prepare soup/dosa batter mix. Consume regularly.',
    'uses': ['Joint pain', 'Arthritis', 'Body stiffness'],
    'treats': ['Joint pain', 'Arthritis', 'Body stiffness'],
    'similar': ['Balloon vine', 'Heart pea'],
  },
  'Centella asiatica': {
    'tamil': 'வல்லாரை',
    'hindi': 'गोटू कोला',
    'scientific': 'Centella asiatica',
    'appearance':
        'A small creeping herb with round, fan-shaped green leaves and thin stems. It grows close to the ground in moist areas.',
    'remedy':
        'Collect fresh leaves and wash them. Grind into paste or juice. Mix with water or milk. Drink once daily.',
    'uses': [
      'Memory improvement',
      'Nerve health',
      'Skin healing',
      'Ulcer treatment'
    ],
    'treats': [
      'Memory disorders',
      'Nerve disorders',
      'Ulcers',
      'Skin diseases'
    ],
    'similar': ['Gotu kola', 'Indian pennywort'],
  },
  'Cissus quadrangularis': {
    'tamil': 'பிரண்டை',
    'hindi': 'हड्जोड',
    'scientific': 'Cissus quadrangularis',
    'appearance':
        'A climbing plant with thick, fleshy, four-angled (quadrangular) green stems. The stems are jointed and have small leaves and tendrils.',
    'remedy':
        'Cut fresh stem pieces and wash them. Crush or grind the stems. Boil in water to prepare a decoction. Drink once daily.',
    'uses': ['Bone fractures', 'Joint pain', 'Bone strengthening'],
    'treats': ['Bone fractures', 'Joint pain', 'Bone weakness'],
    'similar': ['Veldt grape', 'Adamant creeper'],
  },
  'Clitoria ternatea': {
    'tamil': 'சங்கு பூ',
    'hindi': 'अपराजिता',
    'scientific': 'Clitoria ternatea',
    'appearance':
        'A climbing plant with bright blue or white butterfly-shaped flowers. Leaves are small and oval, arranged in pairs.',
    'remedy':
        'Collect fresh flowers and wash them. Boil in water to make herbal tea. Strain and add honey if needed. Drink once daily.',
    'uses': ['Memory improvement', 'Stress relief', 'Eye health'],
    'treats': ['Memory weakness', 'Stress', 'Eye problems'],
    'similar': ['Butterfly pea', 'Asian pigeonwings'],
  },
  'Coleus amboinicus': {
    'tamil': 'கற்பூரவல்லி',
    'hindi': 'पत्थरचूर',
    'scientific': 'Coleus amboinicus',
    'appearance':
        'A succulent herb with thick, soft, hairy leaves having a strong aroma. Leaves are oval with serrated edges.',
    'remedy':
        'Take fresh leaves and wash them. Crush to extract juice OR boil in water. Add honey if needed. Drink warm.',
    'uses': ['Cough relief', 'Cold treatment', 'Throat infection', 'Digestion'],
    'treats': ['Cough', 'Cold', 'Throat infection', 'Digestion issues'],
    'similar': ['Indian borage', 'Mexican mint'],
  },
  'Curcuma longa': {
    'tamil': 'மஞ்சள்',
    'hindi': 'हल्दी',
    'scientific': 'Curcuma longa',
    'appearance':
        'A herbaceous plant with large, long green leaves and underground bright yellow-orange rhizomes. The rhizome has a strong aroma and stains easily.',
    'remedy':
        'Take 1 teaspoon turmeric powder. Add it to a glass of warm milk. Mix well until dissolved. Drink before bedtime.',
    'uses': [
      'Anti-inflammation',
      'Infection control',
      'Wound healing',
      'Immunity boost'
    ],
    'treats': ['Inflammation', 'Infections', 'Wounds', 'Immunity weakness'],
    'similar': ['Ginger', 'Galangal', 'Cardamom'],
  },
  'Cynodon dactylon': {
    'tamil': 'அருகம்புல்',
    'hindi': 'दूर्वा',
    'scientific': 'Cynodon dactylon',
    'appearance':
        'A common grass with thin, long green blades that spread across the ground. It forms dense mats and grows easily in all soils.',
    'remedy':
        'Collect fresh grass and wash well. Grind to extract juice. Filter the juice. Drink on an empty stomach.',
    'uses': [
      'Body heat reduction',
      'Urinary health',
      'Blood purification',
      'Immunity boost'
    ],
    'treats': ['Body heat', 'Urinary problems', 'Blood impurity'],
    'similar': ['Bermuda grass', 'Couch grass'],
  },
  'Eclipta prostrata': {
    'tamil': 'கரிசலாங்கண்ணி',
    'hindi': 'भृंगराज',
    'scientific': 'Eclipta prostrata',
    'appearance':
        'A small herb that grows close to the ground with slender green stems. It has narrow leaves and tiny white daisy-like flowers at the tips.',
    'remedy':
        'Collect fresh leaves and wash them. Grind into a fine paste. Extract juice or apply paste on scalp. Use regularly.',
    'uses': ['Hair fall prevention', 'Liver health', 'Skin care'],
    'treats': ['Hair fall', 'Liver disorders', 'Skin issues'],
    'similar': ['False daisy', 'Yerba de tago'],
  },
  'Eichhornia Crassipes': {
    'tamil': 'நீர் ஆம்பல்',
    'hindi': 'जल कुम्भी',
    'scientific': 'Eichhornia crassipes',
    'appearance':
        'A floating aquatic plant with thick, glossy green leaves and swollen spongy stems that help it float. It produces attractive purple flowers with yellow markings.',
    'remedy':
        'Collect and clean the plant. Dry it under sunlight. Grind into powder. Apply externally on wounds.',
    'uses': ['Skin infection treatment', 'Wound healing'],
    'treats': ['Skin infections', 'Minor wounds'],
    'similar': ['Water hyacinth', 'Pontederia'],
  },
  'Euphorbia hirta': {
    'tamil': 'அம்மன் பச்சரிசி',
    'hindi': 'दूधी',
    'scientific': 'Euphorbia hirta',
    'appearance':
        'A small spreading herb with reddish stems and tiny green leaves often with purple spots. Produces small clustered flowers.',
    'remedy':
        'Collect the plant and wash it. Boil in water for 10 minutes. Strain the liquid. Drink in small amounts.',
    'uses': ['Asthma relief', 'Cough treatment', 'Digestion', 'Skin health'],
    'treats': ['Asthma', 'Cough', 'Digestive issues', 'Skin problems'],
    'similar': ['Asthma plant', 'Garden spurge'],
  },
  'Hemidesmus indicus': {
    'tamil': 'நன்னாரி',
    'hindi': 'अनंतमूल',
    'scientific': 'Hemidesmus indicus',
    'appearance':
        'A slender climbing plant with long roots that have a pleasant aroma. Leaves are simple and green, and roots are brown externally.',
    'remedy':
        'Clean and dry the roots. Soak or boil in water. Strain to prepare syrup or drink. Consume as a cooling drink.',
    'uses': [
      'Body cooling',
      'Urinary health',
      'Blood purification',
      'Skin health'
    ],
    'treats': [
      'Body heat',
      'Urinary issues',
      'Blood impurity',
      'Skin diseases'
    ],
    'similar': ['Indian sarsaparilla', 'Nannari'],
  },
  'Hibiscus Rosasinensis': {
    'tamil': 'செம்பருத்தி',
    'hindi': 'गुड़हल',
    'scientific': 'Hibiscus rosa-sinensis',
    'appearance':
        'A medium-sized shrub with dark green, glossy leaves and large, bright red flowers with prominent stamens. Flowers are soft and attractive.',
    'remedy':
        'Take fresh flowers and leaves. Grind into a smooth paste. Mix with coconut oil. Apply to scalp and leave for 30 minutes before washing.',
    'uses': ['Hair growth', 'Dandruff treatment', 'Scalp nourishment'],
    'treats': ['Hair fall', 'Dandruff', 'Scalp problems'],
    'similar': ['Rosemallow', 'Chinese hibiscus'],
  },
  'Ixora coccinea': {
    'tamil': 'தெட்டி பூ',
    'hindi': 'रुक्मिणी',
    'scientific': 'Ixora coccinea',
    'appearance':
        'A small evergreen shrub with dense clusters of small tubular flowers in red, orange, or pink. Leaves are thick, shiny, and oval-shaped.',
    'remedy':
        'Collect fresh flowers. Boil them in water for 10 minutes. Strain the liquid. Drink as herbal tea.',
    'uses': ['Diarrhea relief', 'Dysentery treatment', 'Stomach health'],
    'treats': ['Diarrhea', 'Dysentery', 'Stomach issues'],
    'similar': ['Jungle geranium', 'Flame of the woods'],
  },
  'Justica adhatoda': {
    'tamil': 'ஆடாதோடை',
    'hindi': 'वासा',
    'scientific': 'Justicia adhatoda',
    'appearance':
        'A medium-sized evergreen shrub with long, lance-shaped dark green leaves. It bears white flowers with purple streaks.',
    'remedy':
        'Collect fresh leaves and wash them. Boil the leaves in water for 10–15 minutes. Strain the decoction. Drink warm once or twice daily.',
    'uses': ['Cough relief', 'Cold treatment', 'Asthma', 'Respiratory health'],
    'treats': ['Cough', 'Cold', 'Asthma', 'Respiratory disorders'],
    'similar': ['Malabar nut', 'Adhatoda'],
  },
  'Leucas aspera': {
    'tamil': 'தும்பை',
    'hindi': 'गुम्मा',
    'scientific': 'Leucas aspera',
    'appearance':
        'A small herb with narrow leaves and white tubular flowers arranged in circular clusters around the stem.',
    'remedy':
        'Take leaves and flowers and wash them. Boil in water for 10 minutes. Strain the liquid. Drink warm.',
    'uses': [
      'Cold relief',
      'Cough treatment',
      'Fever reduction',
      'Insect bite'
    ],
    'treats': ['Cold', 'Cough', 'Fever', 'Insect bites'],
    'similar': ['Thumbai', 'Prickly leucas'],
  },
  'Mimosa pudica': {
    'tamil': 'தொட்டால் சினுங்கி',
    'hindi': 'लाजवंती',
    'scientific': 'Mimosa pudica',
    'appearance':
        'A creeping plant with small compound leaves that fold when touched. It has pink, fluffy ball-like flowers.',
    'remedy':
        'Collect leaves and wash them. Grind into paste. Apply on wounds or swellings. Leave for some time before washing.',
    'uses': [
      'Wound healing',
      'Piles treatment',
      'Anti-inflammation',
      'Skin disorders'
    ],
    'treats': ['Wounds', 'Piles', 'Inflammation', 'Skin disorders'],
    'similar': ['Sensitive plant', 'Touch-me-not'],
  },
  'Morinda tinctoria': {
    'tamil': 'நுணா',
    'hindi': 'आल',
    'scientific': 'Morinda tinctoria',
    'appearance':
        'A small tree with glossy green leaves and small white flowers. Fruits are green turning yellow when ripe, with a rough surface.',
    'remedy':
        'Collect leaves or fruits and wash them. Boil in water. Strain the decoction. Drink regularly.',
    'uses': ['Diabetes control', 'Skin health', 'Ulcer treatment', 'Digestion'],
    'treats': ['Diabetes', 'Skin diseases', 'Ulcers', 'Digestion problems'],
    'similar': ['Indian mulberry', 'Noni'],
  },
  'Murraya koenigii': {
    'tamil': 'கறிவேப்பிலை',
    'hindi': 'करी पत्ता',
    'scientific': 'Murraya koenigii',
    'appearance':
        'A small tree with aromatic, pinnate leaves that are dark green and glossy. It produces small white flowers and tiny black berries.',
    'remedy':
        'Take fresh curry leaves and wash them. Chew them raw in the morning OR grind into paste. Mix with water or buttermilk. Consume daily.',
    'uses': [
      'Diabetes management',
      'Digestion',
      'Hair fall prevention',
      'Anemia'
    ],
    'treats': ['Diabetes', 'Digestion problems', 'Hair fall', 'Anemia'],
    'similar': ['Curry leaf tree', 'Sweet neem'],
  },
  'Ocimum tenuiflorum': {
    'tamil': 'துளசி',
    'hindi': 'तुलसी',
    'scientific': 'Ocimum tenuiflorum',
    'appearance':
        'A small, bushy plant with green or purple leaves that have a strong aroma. It produces tiny purple or white flowers in clusters.',
    'remedy':
        'Take 5–6 fresh leaves and wash them. Boil in a cup of water for 5–10 minutes. Strain and add honey if needed. Drink daily.',
    'uses': ['Cold & Cough', 'Fever', 'Immunity boost', 'Stress relief'],
    'treats': ['Cold', 'Cough', 'Fever', 'Respiratory infections'],
    'similar': ['Mint', 'Lemon basil', 'Thai basil'],
  },
  'Pergularia daemia': {
    'tamil': 'வேலிப்பருத்தி',
    'hindi': 'उटगन',
    'scientific': 'Pergularia daemia',
    'appearance':
        'A twining climber with soft, hairy leaves and milky latex. It bears small greenish-yellow flowers and grows along fences.',
    'remedy':
        'Collect fresh leaves and wash them. Crush to extract juice. Apply externally on affected area. Use regularly.',
    'uses': ['Skin disease treatment', 'Swelling reduction', 'Wound healing'],
    'treats': ['Skin diseases', 'Swelling', 'Wounds'],
    'similar': ['Trellis vine', 'Hairy pergularia'],
  },
  'Phyllanthus amarus': {
    'tamil': 'கீழாநெல்லி',
    'hindi': 'भूमि आमलकी',
    'scientific': 'Phyllanthus amarus',
    'appearance':
        'A small herb with slender stems and tiny, closely arranged leaves resembling a miniature tree. Small green fruits grow under the leaves.',
    'remedy':
        'Take fresh plant and wash it. Grind to extract juice. Mix with water. Drink once daily.',
    'uses': [
      'Liver health',
      'Jaundice treatment',
      'Kidney stones',
      'Infection control'
    ],
    'treats': ['Liver disorders', 'Jaundice', 'Kidney stones', 'Infections'],
    'similar': ['Gale of the wind', 'Stone breaker'],
  },
  'Ricinus communis': {
    'tamil': 'ஆமணக்கு',
    'hindi': 'अरंडी',
    'scientific': 'Ricinus communis',
    'appearance':
        'A tall plant with large, star-shaped leaves that are glossy green or reddish. It produces spiny seed pods containing castor seeds.',
    'remedy':
        'Extract castor oil (or use ready-made oil). Take 1 teaspoon of oil. Mix with warm milk or water. Consume occasionally.',
    'uses': ['Constipation relief', 'Joint pain', 'Anti-inflammation'],
    'treats': ['Constipation', 'Joint pain', 'Inflammation'],
    'similar': ['Castor oil plant', 'Palma christi'],
  },
  'Senna Atriculata': {
    'tamil': 'தண்ணீர்விட்டான்',
    'hindi': 'सेन्ना',
    'scientific': 'Senna auriculata',
    'appearance':
        'A shrub with bright yellow flowers and small, compound leaves. It produces flat seed pods and grows well in dry regions.',
    'remedy':
        'Collect dried flowers or leaves. Boil in water for 10 minutes. Strain and cool slightly. Drink daily.',
    'uses': ['Diabetes management', 'Skin disease', 'Urinary health'],
    'treats': ['Diabetes', 'Skin diseases', 'Urinary problems'],
    'similar': ["Tanner's cassia", 'Avaram senna'],
  },
  'Sesbania grandiflora': {
    'tamil': 'அகத்தி',
    'hindi': 'अगस्त',
    'scientific': 'Sesbania grandiflora',
    'appearance':
        'A fast-growing tree with soft, feathery leaves and large white or red flowers. The flowers are long and curved.',
    'remedy':
        'Collect fresh leaves or flowers. Cook as vegetable OR boil in water. Strain if boiled. Consume regularly.',
    'uses': ['Nutrition boost', 'Ulcer treatment', 'Digestion improvement'],
    'treats': ['Nutritional deficiency', 'Ulcers', 'Digestion problems'],
    'similar': ['Agati', 'Hummingbird tree'],
  },
  'Solanum trilobatum': {
    'tamil': 'தூதுவளை',
    'hindi': 'त्रिकंटक',
    'scientific': 'Solanum trilobatum',
    'appearance':
        'A thorny climbing plant with lobed leaves and small purple flowers. Leaves and stems have small spines.',
    'remedy':
        'Take leaves and remove thorns carefully. Fry or boil leaves. Prepare soup (rasam) or chutney. Consume regularly.',
    'uses': [
      'Asthma relief',
      'Cough treatment',
      'Cold remedy',
      'Respiratory health'
    ],
    'treats': ['Asthma', 'Cough', 'Cold', 'Respiratory problems'],
    'similar': ['Purple fruited pea eggplant', 'Thoothuvalai'],
  },
  'Tinospora cordifolia': {
    'tamil': 'சீந்தில் கொடி',
    'hindi': 'गिलोय',
    'scientific': 'Tinospora cordifolia',
    'appearance':
        'A climbing shrub with thick green stems and heart-shaped leaves. Stems are fleshy and have a slightly rough surface.',
    'remedy':
        'Cut fresh stem pieces and wash them. Crush and boil in water. Strain the decoction. Drink once daily.',
    'uses': [
      'Fever reduction',
      'Diabetes management',
      'Immunity boost',
      'Infection control'
    ],
    'treats': ['Fever', 'Diabetes', 'Infections', 'Immunity weakness'],
    'similar': ['Guduchi', 'Heart-leaved moonseed'],
  },
  'Trifolium Repens': {
    'tamil': 'வெள்ளை மூன்றிலை',
    'hindi': 'सफेद तिपतिया',
    'scientific': 'Trifolium repens',
    'appearance':
        'A low-growing plant with trifoliate (three-part) leaves marked with white patterns. It produces small white ball-shaped flowers.',
    'remedy':
        'Collect fresh flowers and leaves. Boil in water to make tea. Strain the liquid. Drink once daily.',
    'uses': ['Skin health', 'Detoxification', 'Mild infection treatment'],
    'treats': ['Skin disorders', 'Toxin removal', 'Mild infections'],
    'similar': ['White clover', 'Dutch clover'],
  },
  'Ziziphus mauritiana': {
    'tamil': 'இலந்தை',
    'hindi': 'बेर',
    'scientific': 'Ziziphus mauritiana',
    'appearance':
        'A small thorny tree with shiny green leaves and small round fruits that turn yellow or reddish-brown when ripe.',
    'remedy':
        'Collect fresh leaves or fruits. Boil leaves in water OR eat fruits directly. Strain if boiled. Consume regularly.',
    'uses': [
      'Digestion health',
      'Insomnia relief',
      'Wound healing',
      'Immunity boost'
    ],
    'treats': ['Digestion issues', 'Insomnia', 'Wounds', 'Immunity weakness'],
    'similar': ['Indian jujube', 'Ber tree'],
  },
};

// ── Helper: get plant info by predicted name from model ──
Map<String, dynamic>? getPlantInfo(String predictedName) {
  // Try exact match first
  if (plantDatabase.containsKey(predictedName)) {
    return {'name': predictedName, ...plantDatabase[predictedName]!};
  }
  // Try partial match (handles minor name differences)
  final lower = predictedName.toLowerCase();
  for (final entry in plantDatabase.entries) {
    if (lower.contains(entry.key.toLowerCase().split(' ')[0])) {
      return {'name': entry.key, ...entry.value};
    }
  }
  return null;
}

// ── Class labels — will be auto-replaced by class_indices.json after training ──
final List<String> classLabels = [
  'Abutilon Indicum',
  'Acalypha indica',
  'Adhatoda vasica',
  'Aloe barbadensis miller',
  'Alternanthera sessilis',
  'Andrographis paniculata',
  'Azadirachta indica',
  'Boerhavia diffusa',
  'Calotropis gigantea',
  'Canna indica',
  'Cardiospermum halicacabum',
  'Centella asiatica',
  'Cissus quadrangularis',
  'Clitoria ternatea',
  'Coleus amboinicus',
  'Curcuma longa',
  'Cynodon dactylon',
  'Eclipta prostrata',
  'Eichhornia Crassipes',
  'Euphorbia hirta',
  'Hemidesmus indicus',
  'Hibiscus Rosasinensis',
  'Ixora coccinea',
  'Justica adhatoda',
  'Leucas aspera',
  'Mimosa pudica',
  'Morinda tinctoria',
  'Murraya koenigii',
  'Ocimum tenuiflorum',
  'Pergularia daemia',
  'Phyllanthus amarus',
  'Ricinus communis',
  'Senna Atriculata',
  'Sesbania grandiflora',
  'Solanum trilobatum',
  'Tinospora cordifolia',
  'Trifolium Repens',
  'Ziziphus mauritiana',
];
