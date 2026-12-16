import 'package:flutter/material.dart';

void main() => runApp(const JalalMobilityApp());

const brandGreen = Color(0xFF167A50);
const ink = Color(0xFF17231D);

enum AppLanguage { ar, fr, en }

class JalalMobilityApp extends StatefulWidget {
  const JalalMobilityApp({super.key});
  @override
  State<JalalMobilityApp> createState() => _JalalMobilityAppState();
}

class _JalalMobilityAppState extends State<JalalMobilityApp> {
  AppLanguage language = AppLanguage.ar;

  String tr(String key) => translations[language]![key] ?? key;

  @override
  Widget build(BuildContext context) {
    final isArabic = language == AppLanguage.ar;
    return MaterialApp(
      title: 'JALAL DRIVING MOBILITY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        scaffoldBackgroundColor: const Color(0xFFF6F8F6),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: HomeScreen(
          language: language,
          tr: tr,
          onLanguageChanged: (value) => setState(() => language = value),
        ),
      ),
    );
  }
}

const translations = {
  AppLanguage.ar: {
    'home': 'الرئيسية', 'account': 'حسابي', 'choose_service': 'اختار الخدمة',
    'tagline': 'تنقّل، أرسل، وانقل بكل سهولة', 'hero_sub': 'خدمات النقل والتوصيل في تطبيق واحد',
    'cities': 'خدماتنا تنطلق من سلا والرباط والدار البيضاء',
    'ride': 'نقل الركاب فقط', 'delivery': 'الطرود والوجبات والخضر ومشتريات المتاجر',
    'transport': 'الأثاث والبضائع بالفورغونيت أو الشاحنة',
    'account_welcome': 'مرحبا بك في JALAL MOBILITY',
    'login': 'تسجيل الدخول / إنشاء حساب', 'login_sub': 'سيتم تفعيل الحسابات والتحقق من الهاتف في المرحلة القادمة.',
    'driver': 'أنا سائق', 'driver_sub': 'تسجيل السائقين ومراجعة الوثائق قبل تفعيل الحساب.',
    'support': 'المساعدة والدعم', 'support_sub': 'قنوات التواصل والدعم ستضاف قبل الإطلاق.',
    'city': 'المدينة', 'start': 'نقطة الانطلاق', 'destination': 'الوجهة',
    'delivery_place': 'مكان التسليم', 'vehicle': 'نوع المركبة', 'any': 'لا يهم',
    'van': 'فورغونيت', 'truck': 'شاحنة', 'price': 'الثمن المقترح بالدرهم (اختياري)',
    'details': 'تفاصيل إضافية (اختياري)', 'confirm': 'تأكيد الطلب التجريبي',
    'fill_locations': 'عافاك عمّر نقطة الانطلاق والوجهة.',
    'demo_title': 'تم تجهيز الطلب التجريبي',
    'demo_body': 'هذا نموذج أولي فقط. لم يتم إرسال الطلب إلى سائق أو خادم حقيقي.',
    'ok': 'حسناً', 'prototype_note': 'نسخة تجريبية: لا يتم إرسال الطلبات فعلياً.',
    'language': 'اللغة', 'about': 'حول التطبيق',
  },
  AppLanguage.fr: {
    'home': 'Accueil', 'account': 'Mon compte', 'choose_service': 'Choisissez un service',
    'tagline': 'Déplacez-vous, envoyez et transportez facilement',
    'hero_sub': 'Transport et livraison dans une seule application',
    'cities': 'Disponible au départ à Salé, Rabat et Casablanca',
    'ride': 'Transport de passagers uniquement',
    'delivery': 'Colis, repas, légumes et achats en magasin',
    'transport': 'Meubles et marchandises en fourgon ou camion',
    'account_welcome': 'Bienvenue sur JALAL MOBILITY',
    'login': 'Connexion / Créer un compte', 'login_sub': 'Les comptes et la vérification du téléphone seront activés dans une prochaine étape.',
    'driver': 'Je suis chauffeur', 'driver_sub': 'Inscription des chauffeurs et vérification des documents avant activation.',
    'support': 'Aide et assistance', 'support_sub': 'Les moyens de contact seront ajoutés avant le lancement.',
    'city': 'Ville', 'start': 'Lieu de départ', 'destination': 'Destination',
    'delivery_place': 'Lieu de livraison', 'vehicle': 'Type de véhicule', 'any': 'Sans préférence',
    'van': 'Fourgon', 'truck': 'Camion', 'price': 'Prix proposé en MAD (facultatif)',
    'details': 'Détails supplémentaires (facultatif)', 'confirm': 'Confirmer la demande de démonstration',
    'fill_locations': 'Veuillez renseigner le départ et la destination.',
    'demo_title': 'Demande de démonstration préparée',
    'demo_body': 'Ceci est un prototype. La demande n’a pas été envoyée à un chauffeur ni à un serveur réel.',
    'ok': 'OK', 'prototype_note': 'Version de démonstration : les demandes ne sont pas envoyées réellement.',
    'language': 'Langue', 'about': 'À propos',
  },
  AppLanguage.en: {
    'home': 'Home', 'account': 'My account', 'choose_service': 'Choose a service',
    'tagline': 'Ride, send and transport with ease',
    'hero_sub': 'Ride and delivery services in one app',
    'cities': 'Launching in Salé, Rabat and Casablanca',
    'ride': 'Passenger transport only',
    'delivery': 'Parcels, meals, vegetables and store purchases',
    'transport': 'Furniture and goods by van or truck',
    'account_welcome': 'Welcome to JALAL MOBILITY',
    'login': 'Sign in / Create account', 'login_sub': 'Accounts and phone verification will be enabled in a later phase.',
    'driver': 'I am a driver', 'driver_sub': 'Driver registration and document review before activation.',
    'support': 'Help and support', 'support_sub': 'Contact and support channels will be added before launch.',
    'city': 'City', 'start': 'Pickup location', 'destination': 'Destination',
    'delivery_place': 'Delivery location', 'vehicle': 'Vehicle type', 'any': 'No preference',
    'van': 'Van', 'truck': 'Truck', 'price': 'Suggested price in MAD (optional)',
    'details': 'Additional details (optional)', 'confirm': 'Confirm demo request',
    'fill_locations': 'Please enter the pickup and destination.',
    'demo_title': 'Demo request prepared',
    'demo_body': 'This is a prototype only. No request was sent to a real driver or server.',
    'ok': 'OK', 'prototype_note': 'Demo version: requests are not actually sent.',
    'language': 'Language', 'about': 'About',
  },
};

class ServiceOption {
  final String title;
  final String subtitleKey;
  final IconData icon;
  final int id;
  const ServiceOption(this.title, this.subtitleKey, this.icon, this.id);
}

const services = [
  ServiceOption('Jalal Drive', 'ride', Icons.directions_car, 0),
  ServiceOption('Ja Go Delivery', 'delivery', Icons.delivery_dining, 1),
  ServiceOption('Ja Go Transport', 'transport', Icons.local_shipping, 2),
];

class HomeScreen extends StatefulWidget {
  final AppLanguage language;
  final String Function(String) tr;
  final ValueChanged<AppLanguage> onLanguageChanged;
  const HomeScreen({super.key, required this.language, required this.tr, required this.onLanguageChanged});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String city = 'Salé';
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final t = widget.tr;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('JALAL', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, color: ink)),
          Text('DRIVING MOBILITY', style: TextStyle(fontSize: 10, letterSpacing: 2, color: brandGreen, fontWeight: FontWeight.bold)),
        ]),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: t('language'),
            icon: const Icon(Icons.language),
            onSelected: widget.onLanguageChanged,
            itemBuilder: (_) => const [
              PopupMenuItem(value: AppLanguage.ar, child: Text('العربية')),
              PopupMenuItem(value: AppLanguage.fr, child: Text('Français')),
              PopupMenuItem(value: AppLanguage.en, child: Text('English')),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: tab == 0 ? _homeBody() : _accountBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: t('home')),
          NavigationDestination(icon: const Icon(Icons.person_outline), selectedIcon: const Icon(Icons.person), label: t('account')),
        ],
      ),
    );
  }

  Widget _homeBody() {
    final t = widget.tr;
    final cityNames = widget.language == AppLanguage.ar
        ? {'Salé': 'سلا', 'Rabat': 'الرباط', 'Casablanca': 'الدار البيضاء'}
        : {'Salé': 'Salé', 'Rabat': 'Rabat', 'Casablanca': 'Casablanca'};
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(colors: [Color(0xFF123D2B), Color(0xFF198357)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t('tagline'), style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(t('hero_sub'), style: const TextStyle(color: Color(0xFFDCEFE4))),
            const SizedBox(height: 16),
            Row(children: [
              const Icon(Icons.location_on, color: Colors.white70, size: 18),
              const SizedBox(width: 5),
              Expanded(child: Text(t('cities'), style: const TextStyle(color: Colors.white, fontSize: 11))),
            ]),
          ]),
        ),
        const SizedBox(height: 22),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(t('choose_service'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: ink)),
          DropdownButton<String>(
            value: city,
            underline: const SizedBox(),
            items: cityNames.entries.map((e) => DropdownMenuItem(value: e.key, child: Text(e.value))).toList(),
            onChanged: (v) => setState(() => city = v ?? city),
          ),
        ]),
        const SizedBox(height: 10),
        ...services.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => RequestScreen(service: s, city: city, language: widget.language, tr: t),
              )),
              child: Padding(
                padding: const EdgeInsets.all(17),
                child: Row(children: [
                  Container(width: 54, height: 54, decoration: BoxDecoration(color: const Color(0xFFE8F4ED), borderRadius: BorderRadius.circular(15)),
                    child: Icon(s.icon, color: brandGreen, size: 29)),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: ink)),
                    const SizedBox(height: 4),
                    Text(t(s.subtitleKey), style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  ])),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black38),
                ]),
              ),
            ),
          ),
        )),
        const SizedBox(height: 8),
        Text(t('prototype_note'), style: const TextStyle(fontSize: 11, color: Colors.black54)),
      ],
    );
  }

  Widget _accountBody() {
    final t = widget.tr;
    return ListView(padding: const EdgeInsets.all(20), children: [
      const CircleAvatar(radius: 34, backgroundColor: Color(0xFFE2F1E8), child: Icon(Icons.person, size: 36, color: brandGreen)),
      const SizedBox(height: 12),
      Center(child: Text(t('account_welcome'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17))),
      const SizedBox(height: 20),
      _accountTile(Icons.login, t('login'), t('login_sub')),
      _accountTile(Icons.drive_eta, t('driver'), t('driver_sub')),
      _accountTile(Icons.support_agent, t('support'), t('support_sub')),
    ]);
  }

  Widget _accountTile(IconData icon, String title, String subtitle) => Card(
    child: ListTile(leading: Icon(icon, color: brandGreen), title: Text(title), subtitle: Text(subtitle)),
  );
}

class RequestScreen extends StatefulWidget {
  final ServiceOption service;
  final String city;
  final AppLanguage language;
  final String Function(String) tr;
  const RequestScreen({super.key, required this.service, required this.city, required this.language, required this.tr});
  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  final fromController = TextEditingController();
  final toController = TextEditingController();
  final noteController = TextEditingController();
  final priceController = TextEditingController();
  String vehicle = 'any';

  @override
  void dispose() {
    fromController.dispose(); toController.dispose(); noteController.dispose(); priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tr;
    final isTransport = widget.service.id == 2;
    return Directionality(
      textDirection: widget.language == AppLanguage.ar ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.service.title)),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Text('${t('city')}: ${widget.city}', style: const TextStyle(color: brandGreen, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _field(fromController, t('start')),
          _field(toController, widget.service.id == 0 ? t('destination') : t('delivery_place')),
          if (isTransport) ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: vehicle,
              decoration: InputDecoration(labelText: t('vehicle'), border: const OutlineInputBorder()),
              items: [
                DropdownMenuItem(value: 'any', child: Text(t('any'))),
                DropdownMenuItem(value: 'van', child: Text(t('van'))),
                DropdownMenuItem(value: 'truck', child: Text(t('truck'))),
              ],
              onChanged: (v) => setState(() => vehicle = v ?? vehicle),
            ),
          ],
          const SizedBox(height: 12),
          _field(priceController, t('price'), keyboard: TextInputType.number),
          const SizedBox(height: 12),
          _field(noteController, t('details'), maxLines: 3),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              if (fromController.text.trim().isEmpty || toController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('fill_locations'))));
                return;
              }
              showDialog(context: context, builder: (_) => AlertDialog(
                title: Text(t('demo_title')),
                content: Text(t('demo_body')),
                actions: [TextButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, child: Text(t('ok')))],
              ));
            },
            icon: const Icon(Icons.send), label: Text(t('confirm')),
          ),
          const SizedBox(height: 12),
          Text(t('prototype_note'), style: const TextStyle(fontSize: 11, color: Colors.black54)),
        ]),
      ),
    );
  }

  Widget _field(TextEditingController c, String label, {int maxLines = 1, TextInputType? keyboard}) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(controller: c, maxLines: maxLines, keyboardType: keyboard,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder(), filled: true, fillColor: Colors.white)),
  );
}
