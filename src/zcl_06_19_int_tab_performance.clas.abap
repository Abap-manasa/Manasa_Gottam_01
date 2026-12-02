CLASS zcl_06_19_int_tab_performance DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_19_INT_TAB_PERFORMANCE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES tt_flights TYPE STANDARD TABLE OF /dmo/flight
                   With NON-UNIQUE KEY carrier_id connection_id flight_date.

   DATA flights TYPE tt_flights.

*    Tabelle aus der Datenbank füllen

SELECT FROM /dmo/flight FIELDS * INTO TABLE @flights.

* Tabelle selbst füllen

* Erste Datensatz

*flights = VALUE #( ( client = sy-mandt carrier_id = 'LH' connection_id = 0400 flight_date = '20260723' plane_type_id = '747-400' price = '600' currency_code = 'EUR' )
*                      ( client = sy-mandt carrier_id = 'LH' connection_id = 0400 flight_date = '20270813' plane_type_id = '747-400' price = '600' currency_code = 'EUR' ) ).


*sort flights.

*sort flights BY currency_code flight_date.

*sort flights BY currency_code ASCENDING
*                flight_date   DESCENDING .

SORT flights BY carrier_id connection_id.  " before eliminating duplicates we should do sorting based upon those columns

DELETE ADJACENT DUPLICATES FROM flights             " nothing deleted duplicates must be adjacent
COMPARING carrier_id connection_id.               "after adding duplicates will deleted according to column names

out->write( flights ).

  ENDMETHOD.
ENDCLASS.
