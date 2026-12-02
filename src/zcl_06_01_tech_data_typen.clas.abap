CLASS zcl_06_01_tech_data_typen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_01_TECH_DATA_TYPEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   vollständig ABAP datatypes

  DATA gv_num TYPE i.
  gv_num = 2147483647.
  out->write( gv_num ).

DATA gv_name TYPE string.
  gv_name = 'Hallo MANASA'.
  out->write( gv_num ).

DATA datum TYPE d.
out->write( datum ).

DATA zeit TYPE t.
out->write( zeit ).

* Unvollständig

DATA name TYPE c LENGTH 10 VALUE 'MANASA G'.
out->write( name ).

DATA plz TYPE n LENGTH 5.   " Digits only
plz = 32547.
out->write( plz ).

DATA erg TYPE p LENGTH 16 DECIMALS 14.   "highest decimal point range
erg = 10 / 3.
out->write( erg ).

  ENDMETHOD.
ENDCLASS.
