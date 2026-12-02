CLASS zcl_06_23_interface DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_23_INTERFACE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   DATA rental TYPE REF TO lcl_rental.

   DATA carrier TYPE REF TO lcl_carrier.

rental = new #( iv_name = 'MANASA RENTALS' ).

carrier = new #( iv_name = 'MANASA CARRIER DETAILS' ).

out->write( 'Autovermietung' ).
out->write( rental->my_name ).
out->write( '---------------' ).

out->write( 'Fluggesellschaft' ).
out->write( carrier->mv_name ).
out->write( '---------------' ).


  ENDMETHOD.
ENDCLASS.
