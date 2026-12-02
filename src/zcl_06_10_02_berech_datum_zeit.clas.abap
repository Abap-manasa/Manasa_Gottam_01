CLASS zcl_06_10_02_berech_datum_zeit DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_10_02_BERECH_DATUM_ZEIT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*Datum und zeittypen

  DATA var_date2 TYPE d.
  DATA days_between TYPE i.
  DATA var_date TYPE d.

  var_date = '20261106'.
  var_date2 = '20261223'.

  days_between = var_date2 - var_date.


  out->write( days_between ).


  ENDMETHOD.
ENDCLASS.
