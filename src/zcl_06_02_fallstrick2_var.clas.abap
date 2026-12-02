CLASS zcl_06_02_fallstrick2_var DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_02_FALLSTRICK2_VAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
* Nicht erfolgreich zuweisung

  DATA var_string TYPE string.
  DATA var_int TYPE i.

  DATA var_pack TYPE p LENGTH 3 DECIMALS 2.
TRY.
*  var_string = 'ABCDE'.
*  var_int = var_string.
*
*  out->write( var_int ).

  var_string = '1000'.
  var_pack = var_string.

 out->write( var_pack ).

 CATCH CX_SY_CONVERSION_NO_NUMBER.
 out->write( |STRING IST KEIN INTEGER | ).

  CATCH CX_SY_CONVERSION_OVERFLOW.
 out->write( |NUMMER IST zu lang | ).

ENDTRY.
  ENDMETHOD.
ENDCLASS.
