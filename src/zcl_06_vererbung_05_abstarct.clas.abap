CLASS zcl_06_vererbung_05_abstarct DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_VERERBUNG_05_ABSTARCT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA fahrzeuge TYPE REF TO lcl_fahrzeuge.
  DATA lkw TYPE REF TO lcl_lkw.
  DATA bus TYPE REF TO lcl_bus.

  lkw = New #( i_hersteller = 'MAN'
               i_typ = 'TGX'
              i_ps = 400
              i_ladung = 40000 ).

 out->write( 'Ausgabe mit Objektreferenz LKW, bis hier nur geerbte Methoden aus der Oberklasse' ).
 out->write(  lkw->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).

 bus = NEW #( i_hersteller = 'TEMSA'
              i_typ     =  'MD9'
              i_ps      = 337
              i_sitze   = 40 ).

  out->write( 'Ausgabe mit Objektreferenz LKW, bis hier nur geerbte Methoden aus der Oberklasse' ).
 out->write(  bus->get_attributes(  ) ).
 out->write( '---------------------------------------------------------------------------------' ).


  ENDMETHOD.
ENDCLASS.
