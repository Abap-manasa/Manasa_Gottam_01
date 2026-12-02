CLASS zcl_06_09_abschneiden_verhind DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_09_ABSCHNEIDEN_VERHIND IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*Abschneiden und Runden

  DATA var_string TYPE string.
  DATA var_char TYPE C LENGTH 3.
  DATA var_date TYPE d.

  var_string = 'HELLO'.
  var_char = var_string.

  out->write( var_char ).  " hier kommt HEL inhalt wir abgeschnitten


TRY.

var_char = EXACT #( var_string ).
CATCH cx_sy_conversion_error.

out->write( 'String muss abgeschnitten werden , Exact has ine Ausname ausgelöst ' ).

ENDTRY.

var_date = 'KASSALLA'.

out->write( var_date ).

TRY.

var_date = EXACT #( 'KASSALLA' ).

CATCH cx_sy_conversion_error.

out->write( 'kein gültiges Datum' ).

ENDTRY.

var_date = '20260630'. "yyyy-mm-dd format

out->write( var_date ).

TRY.
var_date = EXACT #( '20260631' ).   " not allowed more than 30 for days ex. 31 or 32

CATCH cx_sy_conversion_error.

out->write( 'kein gültiges Datum' ).
ENDTRY.

  ENDMETHOD.
ENDCLASS.
