CLASS zcl_06_vererbung_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_VERERBUNG_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA fahrzeuge TYPE REF TO lcl_fahrzeuge.
  DATA lkw TYPE REF TO lcl_lkw.

  lkw = New #( i_hersteller = 'MAN'
               i_typ = 'TGX'
              i_ps = 400 ).

 out->write( 'Ausgabe mit Objektreferenz LKW, bis hier nur geerbte Methoden aus der Oberklasse' ).
 out->write(  lkw->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).

  ENDMETHOD.
ENDCLASS.
