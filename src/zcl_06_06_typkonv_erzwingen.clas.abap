CLASS zcl_06_06_typkonv_erzwingen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_06_TYPKONV_ERZWINGEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


"konvertierung des Erzwungen TYPs

" Result hat den TYPE c.

DATA(result) = '20161106'.  " here consider it as char since single quotes (from Literal typ )

out->write(  result ).

DATA(result2) = CONV d( '20161106' ).

out->write( result2 ).
  ENDMETHOD.
ENDCLASS.
