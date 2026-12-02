CLASS zcl_06_13_zeichenketten DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_13_ZEICHENKETTEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA text TYPE string VALUE `  SAP BTP, ABAP enviroment  `.

  out->write( |Input String                        = { text }| ).

** Beschreibungsfunktion (gibt ganzzahligen Wert zurück)

   DATA result_int TYPE i.

   result_int = numofchar( text ).

   out->write( |NUMOFCHAR                           = { result_int } | ).

   result_int = find( val = text sub = 'env' ).

   out->write( |FIND 'env'                          = { result_int } | ).


** Bearbeitungsfunktion (gibt einen String Wert zurück)

   DATA result_string TYPE string.

   result_string = replace( val = text sub = 'env' with = 'Env' ).

   out->write( |REPLACE 'env' with 'Env'            = { result_string } | ).

** Prädikatsfunktionsfunktion (dient als logischer Ausdruck)

   IF contains( val = text sub = 'env' ).

   out->write( |CONTAINS 'env'                      = is true | ).

   ELSE.

   out->write( |CONTAINS 'env'                      = is false | ).

   ENDIF.

** " Verwende die Funktion XSDBOOL( ), um die Prädikatsfunktion
   " in die Werte 'X' (für Wahr) und ' ' für falsch

    DATA result_char1 TYPE abap_bool.     " Type C LENGHT 1

    result_char1 = xsdbool( contains( val = text sub = 'env' ) ).

   out->write( |XSDBOOL(CONTAINS 'env')             = { result_char1 } | ).





  ENDMETHOD.
ENDCLASS.
