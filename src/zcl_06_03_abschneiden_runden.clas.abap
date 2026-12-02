CLASS zcl_06_03_abschneiden_runden DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_03_ABSCHNEIDEN_RUNDEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*Abschneiden und Runden

  DATA var_string TYPE string.
  DATA var_char TYPE C LENGTH 3.
  DATA var_pack TYPE p LENGTH 3 DECIMALS 3.

  var_string = 'HELLO'.
  var_char = var_string.

  out->write( var_char ).  " hier kommt HEL inhalt wir abgeschnitten

  var_pack = 1 / 4 .

 out->write( var_pack ).

  var_pack = 1 / 8 .  " 0.125  wenn Decimals auf 3 nach komma stellen.

 out->write( var_pack ).


  ENDMETHOD.
ENDCLASS.
