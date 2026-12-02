CLASS zcl_06_02_bsp_testklass DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_02_BSP_TESTKLASS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA lo_compute TYPE REF TO lcl_compute.

  CREATE OBJECT lo_compute.

  lo_compute->summe(
  EXPORTING
  iv_zahl1 = 10
  iv_zahl2 = 20
  IMPORTING
  ev_result = DATA(lv_result) ).

  out->write( lv_result ).

  ENDMETHOD.
ENDCLASS.
