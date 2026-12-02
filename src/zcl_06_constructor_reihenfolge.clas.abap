CLASS zcl_06_constructor_reihenfolge DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_CONSTRUCTOR_REIHENFOLGE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   DATA ober TYPE REF TO lcl_super1.
   DATA unter TYPE REF to lcl_sub1.

   CREATE OBJECT unter.

   LOOP AT lcl_super1=>table INTO DATA(oha).
   out->write(  oha ).
   ENDLOOP.

   ENDMETHOD.
ENDCLASS.
