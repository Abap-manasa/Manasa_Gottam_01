CLASS zcl_06_10_01_berech_dat_zeit DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_10_01_BERECH_DAT_ZEIT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*Datum und zeittypen

  DATA var_time TYPE t.
  DATA var_time_zone TYPE c LENGTH 6.
  DATA var_date TYPE d.

*  var_date = '20261106'.
*  var_time = '155432'.

var_date = cl_abap_context_info=>get_system_date(  ).
var_time = cl_abap_context_info=>get_system_time(  ).
var_time_zone = cl_abap_context_info=>get_user_time_zone(  ).

  out->write( var_time_zone ).
  out->write( var_time ).
  out->write( var_date ).


  ENDMETHOD.
ENDCLASS.
