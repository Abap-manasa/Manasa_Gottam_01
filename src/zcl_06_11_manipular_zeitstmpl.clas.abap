CLASS zcl_06_11_manipular_zeitstmpl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_11_MANIPULAR_ZEITSTMPL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*Abbildung 53.

  DATA var_utc TYPE utclong.

  var_utc = utclong_current( ).

  out->write( var_utc ).

*  Abbildung Manipulation von zeitstampel

  var_utc = utclong_add( val = var_utc hours = +1 ).  "standard refernce time = difference 1 hous to Germany

  out->write( var_utc ).

  ENDMETHOD.
ENDCLASS.
