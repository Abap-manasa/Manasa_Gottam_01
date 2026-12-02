CLASS zcl_06_04_unerwartete_ergebnis DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_04_UNERWARTETE_ERGEBNIS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*Unexpected results von zuordnungen

DATA var_date TYPE d.
  DATA var_string TYPE string.
  DATA var_int TYPE i.
  DATA var_n TYPE n LENGTH 4.
  DATA var_time TYPE t.

*var_date = sy-datum.   should not use like this.

var_date = cl_abap_context_info=>get_system_date(  ).

out->write( var_date ).

var_int = var_date.

out->write( var_int ).  " 01.01.0001 + 73927 Tage dann kommt der 2026-11-06 bei raus
                        " Also anzahl derTage seit 01.01.0001

var_string = 'R2D2'.    "0022 weil ungültige zeichen werden entfernt

var_n = var_string.
out->write( var_n ).

var_date = 'KASALLAA'.  "warnung aber Datum kann hold invalid values

out->write( var_date ).

var_time = cl_abap_context_info=>get_system_time(  ).
var_int = var_time.    "Anzahl dersekunden nach Mitternacht

out->write( var_int ).

  ENDMETHOD.
ENDCLASS.
