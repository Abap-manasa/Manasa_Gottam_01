CLASS zcl_06_05_inline_deklaration DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_05_INLINE_DEKLARATION IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Fallstricke bei Inline Deklaration
DATA(result) = 5 * 10.

out->write( | 5 * 10 = { result } | ).

DATA(result2) = 5 / 10.

out->write( | 5 / 10 = { result2 } | ).
  ENDMETHOD.
ENDCLASS.
