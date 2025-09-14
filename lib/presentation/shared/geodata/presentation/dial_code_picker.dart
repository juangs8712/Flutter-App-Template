import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';


import '../../inputs/inputs.dart';
import '../../usage_dialogs/usage_dialogs.dart';
import '../data/country_language.dart';

// -----------------------------------------------------
final _countryLanguajes = CountryLanguages.fromMap( countryLanguageData );
// -----------------------------------------------------
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class DialCodePicker extends StatefulWidget {
  const DialCodePicker({
    super.key,
    this.errorText,
    this.labelText,
    this.initialDialCode,
    this.initialValue,
    this.onChanged,
    this.onChangedDialCode,
  });

  final String? errorText;
  final String? labelText;
  final String? initialValue;
  final DialCode? initialDialCode;
  final void Function(String value)? onChanged;
  final void Function(DialCode dialCode)? onChangedDialCode;

  @override
  State<DialCodePicker> createState() => _DialCodePickerState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _DialCodePickerState extends State<DialCodePicker> with SimpleDialogMixin {
  DialCode? selectedCountry;
  late FocusNode _focusNode;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _focusNode = FocusNode();

    if ( widget.initialDialCode != null ) {
      selectedCountry = widget.initialDialCode;
    }
  }
  // -----------------------------------------------------
  @override
  dispose(){
    _focusNode.dispose();
    super.dispose();
  }
  // -----------------------------------------------------
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if ( state == AppLifecycleState.resumed ) {
      // log('AppLifecycleState.resumed');
    }
  }
  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: widget.initialValue,
      inputFormatters: [ InputFormatterInt() ],
      keyboardType: TextInputType.phone,
      focusNode: _focusNode,
      decoration: InputDecoration(
        labelText: widget.labelText ?? 'Móvil *',
        errorText: widget.errorText,
        prefixIcon: Icon( Icons.phone_outlined, color: Theme.of(context).colorScheme.secondaryContainer),
        prefix: selectedCountry != null
          ? Padding(
              padding: const EdgeInsets.only( right: 5.0),
              child: Text( '(${selectedCountry!.dialCode})' ),
            )
          : null,
        suffixIcon: selectedCountry != null
          ? IconButton(
              icon: _buildPrefixIcon(),
              onPressed: () => showSimpleDialog(
                // contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                content: CountryPickerDialogContent(
                  onTap: (countryCode) {
                    setState(() => selectedCountry = countryCode );
                    if ( widget.onChangedDialCode != null ) {
                      widget.onChangedDialCode!( countryCode );
                    }
                  },
                )
              ),
            )
          : null,
      ),
      onChanged: (value) {
        if ( widget.onChanged != null ) {
          widget.onChanged!(value);
        }
      },
    );
  }
  // -----------------------------------------------------
  Widget _buildPrefixIcon(){
    return Container(
      decoration: _buildFlagDecoration(),
      clipBehavior: Clip.hardEdge,
      // padding: const EdgeInsets.all(1),
      child: Image.asset( 
        'assets/flags/${selectedCountry!.code.toLowerCase()}.png',
        width: 32,
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildFlagDecoration() => BoxDecoration(
    borderRadius: BorderRadius.circular(3),
    // border: Border.all(color: Colors.blueGrey.withOpacity(0.5)),
    // boxShadow: const[
    //   BoxShadow( color: Colors.black26, blurRadius: 5 ),
    // ]
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CountryPickerDialogContent extends StatefulWidget {
  const CountryPickerDialogContent({
    super.key, 
    required this.onTap,
  });

  final void Function(DialCode countryCode ) onTap;

  @override
  State<CountryPickerDialogContent> createState() => _DialCodePickerDialogContentState();
}
// -----------------------------------------------------
class _DialCodePickerDialogContentState extends State<CountryPickerDialogContent> {
  late final TextEditingController controller;
  List<DialCode> visibleCountries = List<DialCode>.from(_countryLanguajes.dialCodes);

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
    controller.addListener((){
      final filter = controller.text.toLowerCase();
      if ( controller.text.isEmpty && visibleCountries.length != _countryLanguajes.dialCodes.length ) {
        visibleCountries.clear();
        visibleCountries.addAll( _countryLanguajes.dialCodes );
        setState(() {});
      }

      if ( controller.text.isNotEmpty ) {
        visibleCountries.clear();
        visibleCountries.addAll( _countryLanguajes.dialCodes.where((country)=> 
          country.dialCode.contains( filter ) || 
          country.name.toLowerCase().contains( filter )
        ));
        setState(() {});
      }
    });
  }
  // -----------------------------------------------------
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  // -----------------------------------------------------
  void _onFieldSubmitted(String value ){
    if ( visibleCountries.isNotEmpty ) {
      widget.onTap(visibleCountries.first);
      context.pop();
    }
  }
  // -----------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 250,
      height: 400,
      child: Column(
        children: [
          TextFormField(
            autofocus: true,
            controller: controller,
            decoration: InputDecoration(
              prefixIcon: const Icon( Icons.search ),
              suffixIcon: controller.text.isNotEmpty
                ? IconButton(
                    onPressed: ()=> controller.clear(), 
                    icon: const Icon(Icons.clear, size: 18, color: Colors.blueGrey,)
                  )
                : null
            ),
            onFieldSubmitted: _onFieldSubmitted,
          ),
          const SizedBox( height: 20,),

          Expanded(
            child: ListView.builder(
              itemCount: visibleCountries.length,
              itemBuilder: (context, index) {
                final country = visibleCountries[index];
                return ListTile(
                  selected: index == 0,
                  selectedTileColor: theme.primaryColorDark,
                  selectedColor: theme.primaryColorLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  leading: Container(
                    decoration: _buildFlagDecoration(),
                    clipBehavior: Clip.hardEdge,
                    child: Image.asset( 
                      'assets/flags/${country.code.toLowerCase()}.png',
                      width: 32,
                    ),
                  ),
                  title: Text( country.name ),
                  subtitle: Text( country.dialCode ),
                  onTap: () {
                    widget.onTap(country);
                    context.pop();
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  // -----------------------------------------------------
  BoxDecoration _buildFlagDecoration() => BoxDecoration(
    borderRadius: BorderRadius.circular(3),
    boxShadow: const[
      BoxShadow( color: Colors.black54, blurRadius: 1 ),
    ]
  );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~