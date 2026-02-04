
import 'package:flutter/services.dart' 
    show FilteringTextInputFormatter;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class InputFormatters{
  static final allowInteger
    = FilteringTextInputFormatter.allow( 
      RegExp( r'([0-9]*)' ) );

  static bool emailValid( String email ) 
    => RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch( email );

  static bool rutValid( String rut )
    => RegExp( r'^[0-9]{1,2}.[0-9]{3}.[0-9]{3}-[0-9Kk]{1}' )
      .hasMatch( rut );

  static bool phoneValid( String rut )
    => RegExp( r'^(\+?56)?(\s?)(0?9)(\s?)[98765432]\d{7}$' )
      .hasMatch( rut );
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~