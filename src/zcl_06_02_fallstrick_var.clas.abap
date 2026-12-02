CLASS zcl_06_02_fallstrick_var DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_02_FALLSTRICK_VAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


* erfolgreich zuweisung

  DATA var_string TYPE string.
  DATA var_int TYPE i.
  DATA var_date TYPE d.

  var_string = '12345'.
  var_int = var_string.

  out->write( var_int ).

  var_string = '20261106'.
  var_date = var_string.

  out->write( var_date ).
  ENDMETHOD.
ENDCLASS.
