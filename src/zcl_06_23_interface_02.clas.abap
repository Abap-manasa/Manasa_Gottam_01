CLASS zcl_06_23_interface_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_23_INTERFACE_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA partner TYPE REF TO lif_partner.  " refernce of Interface

   DATA rental TYPE REF TO lcl_rental.

   DATA carrier TYPE REF TO lcl_carrier.

rental = new #( iv_name = 'MANASA RENTALS' ).

carrier = new #( iv_name = 'MANASA CARRIER DETAILS' ).

partner = rental.  " upcast

out->write( 'Autovermietung' ).
*out->write( rental->my_name ).
out->write( partner->get_name(  ) ).
*out->write( rental->lif_partner~get_name(  ) ).  " also possible
out->write( '---------------' ).

partner = carrier.  "upcast from carrier

out->write( 'Fluggesellschaft' ).
*out->write( carrier->mv_name ).
out->write( partner->get_name( ) ).
*out->write( carrier->lif_partner~get_name(  ) ).
out->write( '---------------' ).


  ENDMETHOD.
ENDCLASS.
