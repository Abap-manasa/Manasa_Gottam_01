CLASS zcl_06_19_04_fldsym_example DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_19_04_FLDSYM_EXAMPLE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA(flights) = NEW lcl_demo(  ).

 flights->use_work_area(  ).
 flights->use_field_symbol(  ).



out->write( ' Checking performancewith Field symbols' ).

  ENDMETHOD.
ENDCLASS.
