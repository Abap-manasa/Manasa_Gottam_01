CLASS zcl_06_10_03_datum_offset_lang DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_10_03_DATUM_OFFSET_LANG IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*Datum und zeittypen

  DATA var_month TYPE n LENGTH 2.
  DATA var_date TYPE d.


*
var_date = cl_abap_context_info=>get_system_date(  ).

var_month = var_date+4(2).  "after4 digits year month will come. Offsetnund Länge/ Jahr: var_date(4) /monat : var_date+4(2)/tag:var_date:var_date(6) +2
*var_tag = var_date+6(2).  "after 6 digits year day will come



out->write( var_date ).
out->write( var_month ).



  ENDMETHOD.
ENDCLASS.
