CLASS zcl_06_vehicle_inheritance_03 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_VEHICLE_INHERITANCE_03 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA bus TYPE REF TO zcl_06_vehicle_inheritance_02.

  bus = NEW #( i_hersteller = 'TEMSA'
               i_typ        = 'MD9'
               i_ps         = 337
               i_sitze      = 40 ).


   out->write( 'Ausgabe mit Objektreferenz BUS' ).
   out->write( bus->get_attributes(  ) ).
   out->write( '----------------------------------------------' ).

  ENDMETHOD.
ENDCLASS.
