CLASS zcl_06_12_textsymbole DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_12_TEXTSYMBOLE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

out->write( 'EMPLOYEE' ).  " Textliteral keine änderungen möglich
out->write( text-001 )." strg+1 , u can see this text in zcl_06_12_textsymbole Textelements file, kann auch dertextgeladen weden

out->write( 'Boss'(mng) ). "Übersichtlicher



  ENDMETHOD.
ENDCLASS.
