import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key});

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  // Polices personnalisées
  final TextStyle _titleStyle = GoogleFonts.montserrat(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  final TextStyle _labelStyle = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.grey,
  );
  final TextStyle _buttonStyle = GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.0,
  );
  final TextStyle _bodyStyle = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  // Couleurs
  final Color _primaryColor = const Color(0xFFE7060E);
  final Color _secondaryColor = Colors.black;
  final Color _backgroundColor = Colors.grey[100]!;
  final Color _cardColor = Colors.white;

  // Formulaire
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _dateController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedGenre;
  String? _selectedCountry;
  String? _selectedState;
  String? _selectedCity;
  String? _selectedTaillePull;
  bool _acceptConditions = false;

  bool _genreError = false;
  bool _conditionsError = false;

  // Données géographiques
  final Map<String, List<String>> countryState = {
    'Tunisie': ['Tunis', 'Sfax', 'Sousse'],
    'France': ['Île-de-France', 'Provence', 'Normandie'],
  };

  final Map<String, List<String>> stateCity = {
    'Tunis': ['Tunis Ville', 'La Marsa', 'Ariana'],
    'Sfax': ['Sfax Ville', 'Sakiet Ezzit'],
    'Sousse': ['Sousse Ville', 'Kalaa Kebira'],
    'Île-de-France': ['Paris', 'Versailles'],
    'Provence': ['Marseille', 'Nice'],
    'Normandie': ['Rouen', 'Caen'],
  };

  @override
  void dispose() {
    _emailController.dispose();
    _nomController.dispose();
    _prenomController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(now.year - 18),
      firstDate: DateTime(1900),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: _primaryColor,
              onPrimary: Colors.white,
              onSurface: _secondaryColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: _primaryColor,
              ),
            ),
            textTheme: TextTheme(
              labelLarge: GoogleFonts.roboto(),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _submit() {
    setState(() {
      _genreError = _selectedGenre == null;
      _conditionsError = !_acceptConditions;
    });

    if (!_formKey.currentState!.validate() || _genreError || _conditionsError) {
      if (_conditionsError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Vous devez accepter les conditions',
              style: GoogleFonts.roboto(),
            ),
            backgroundColor: _primaryColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
      if (_genreError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Veuillez sélectionner un genre',
              style: GoogleFonts.roboto(),
            ),
            backgroundColor: _primaryColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
      return;
    }

    if (_selectedCountry == null || _selectedState == null || _selectedCity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Veuillez sélectionner pays, état et ville',
            style: GoogleFonts.roboto(),
          ),
          backgroundColor: _primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Inscription réussie !',
          style: GoogleFonts.roboto(),
        ),
        backgroundColor: _primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    // Ici tu peux ajouter la logique d’envoi du formulaire, API, etc.
  }

  @override
  Widget build(BuildContext context) {
    final states = countryState[_selectedCountry] ?? [];
    final cities = stateCity[_selectedState] ?? [];

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Titre
                Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    'INSCRIPTION',
                    style: GoogleFonts.montserrat(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: _primaryColor,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Formulaire en carte
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _emailController,
                        label: 'Email',
                        hintText: 'exemple@domaine.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Email requis';
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(value)) {
                            return 'Email invalide';
                          }
                          return null;
                        },
                        icon: Icons.email_outlined,
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _nomController,
                              label: 'Nom',
                              validator: (value) =>
                              value == null || value.isEmpty ? 'Nom requis' : null,
                              icon: Icons.person_outline,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _prenomController,
                              label: 'Prénom',
                              validator: (value) =>
                              value == null || value.isEmpty ? 'Prénom requis' : null,
                              icon: Icons.person_outline,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Date de naissance
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8, bottom: 4),
                            child: Text('Date de naissance', style: _labelStyle),
                          ),
                          GestureDetector(
                            onTap: () => _selectDate(context),
                            child: AbsorbPointer(
                              child: TextFormField(
                                controller: _dateController,
                                style: _bodyStyle,
                                decoration: InputDecoration(
                                  hintText: 'JJ/MM/AAAA',
                                  hintStyle: _bodyStyle.copyWith(color: Colors.grey),
                                  prefixIcon: Icon(Icons.calendar_today_outlined,
                                      size: 20, color: _secondaryColor),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(color: _primaryColor, width: 2),
                                  ),
                                ),
                                validator: (value) =>
                                _selectedDate == null ? 'Date requise' : null,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Genre
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8, bottom: 4),
                            child: Text('Genre', style: _labelStyle),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: ChoiceChip(
                                  label: Text('Homme', style: _bodyStyle),
                                  selected: _selectedGenre == 'Homme',
                                  onSelected: (selected) {
                                    setState(() {
                                      _selectedGenre = selected ? 'Homme' : null;
                                      _genreError = false;
                                    });
                                  },
                                  selectedColor: _primaryColor,
                                  labelStyle: TextStyle(
                                    color: _selectedGenre == 'Homme'
                                        ? Colors.white
                                        : _secondaryColor,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ChoiceChip(
                                  label: Text('Femme', style: _bodyStyle),
                                  selected: _selectedGenre == 'Femme',
                                  onSelected: (selected) {
                                    setState(() {
                                      _selectedGenre = selected ? 'Femme' : null;
                                      _genreError = false;
                                    });
                                  },
                                  selectedColor: _primaryColor,
                                  labelStyle: TextStyle(
                                    color: _selectedGenre == 'Femme'
                                        ? Colors.white
                                        : _secondaryColor,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_genreError)
                            Padding(
                              padding: const EdgeInsets.only(left: 8, top: 4),
                              child: Text(
                                'Veuillez sélectionner un genre',
                                style: GoogleFonts.roboto(
                                  color: _primaryColor,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Âge affiché
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.cake_outlined, size: 20, color: _secondaryColor),
                            const SizedBox(width: 12),
                            Text(
                              _selectedDate == null
                                  ? 'Âge : --'
                                  : 'Âge : ${DateTime.now().year - _selectedDate!.year} ans',
                              style: _bodyStyle.copyWith(color: _secondaryColor),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Taille de pull
                      _buildDropdown(
                        label: 'Taille de pull',
                        value: _selectedTaillePull,
                        items: ['XS', 'S', 'M', 'L', 'XL', 'XXL', 'XXXL'],
                        onChanged: (val) => setState(() => _selectedTaillePull = val),
                        validator: (val) => val == null ? 'Sélectionnez une taille' : null,
                        icon: Icons.straighten_outlined,
                      ),

                      const SizedBox(height: 16),

                      // Pays, état, ville
                      _buildDropdown(
                        label: 'Pays',
                        value: _selectedCountry,
                        items: countryState.keys.toList(),
                        onChanged: (val) {
                          setState(() {
                            _selectedCountry = val;
                            _selectedState = null;
                            _selectedCity = null;
                          });
                        },
                        validator: (val) => val == null ? 'Pays requis' : null,
                        icon: Icons.public_outlined,
                      ),

                      const SizedBox(height: 12),

                      if (_selectedCountry != null)
                        _buildDropdown(
                          label: 'État',
                          value: _selectedState,
                          items: states,
                          onChanged: (val) {
                            setState(() {
                              _selectedState = val;
                              _selectedCity = null;
                            });
                          },
                          validator: (val) => val == null ? 'État requis' : null,
                          icon: Icons.map_outlined,
                        ),

                      if (_selectedState != null) ...[
                        const SizedBox(height: 12),
                        _buildDropdown(
                          label: 'Ville',
                          value: _selectedCity,
                          items: cities,
                          onChanged: (val) => setState(() => _selectedCity = val),
                          validator: (val) => val == null ? 'Ville requise' : null,
                          icon: Icons.location_city_outlined,
                        ),
                      ],

                      const SizedBox(height: 20),

                      // Conditions d'utilisation
                      Row(
                        children: [
                          Transform.scale(
                            scale: 1.2,
                            child: Checkbox(
                              value: _acceptConditions,
                              onChanged: (val) {
                                setState(() {
                                  _acceptConditions = val ?? false;
                                  _conditionsError = !_acceptConditions;
                                });
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              activeColor: _primaryColor,
                            ),
                          ),
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: "J'accepte les ",
                                    style: _bodyStyle.copyWith(color: _secondaryColor),
                                  ),
                                  TextSpan(
                                    text: "conditions d'utilisation",
                                    style: _bodyStyle.copyWith(
                                      color: _primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_conditionsError)
                        Padding(
                          padding: const EdgeInsets.only(left: 8, top: 4),
                          child: Text(
                            'Vous devez accepter les conditions',
                            style: GoogleFonts.roboto(
                              color: _primaryColor,
                              fontSize: 12,
                            ),
                          ),
                        ),

                      const SizedBox(height: 24),

                      // Bouton Inscription
                      ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'S\'INSCRIRE',
                          style: _buttonStyle.copyWith(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget pour champ texte
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? hintText,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text(label, style: _labelStyle),
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: _bodyStyle,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: _bodyStyle.copyWith(color: Colors.grey),
            prefixIcon: icon != null ? Icon(icon, size: 20, color: _secondaryColor) : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: _primaryColor, width: 2),
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }

  // Widget pour dropdown
  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
    required String? Function(String?)? validator,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text(label, style: _labelStyle),
        ),
        DropdownButtonFormField<String>(
          value: value,
          items: items.map((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val, style: _bodyStyle),
            );
          }).toList(),
          onChanged: onChanged,
          validator: validator,
          style: _bodyStyle,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon, size: 20, color: _secondaryColor) : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: _primaryColor, width: 2),
            ),
          ),
          borderRadius: BorderRadius.circular(10),
          icon: Icon(Icons.arrow_drop_down, color: _secondaryColor),
          dropdownColor: _cardColor,
        ),
      ],
    );
  }
}
