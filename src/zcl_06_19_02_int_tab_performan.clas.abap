CLASS zcl_06_19_02_int_tab_performan DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_19_02_INT_TAB_PERFORMAN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  copying Data from one internal table to another using #corresponding and also extracting value from 2 tables using new syntax

*TYPES: BEGIN OF st_connection,
*       carrier_id TYPE /dmo/carrier_id,
*       connection_id TYPE /dmo/connection_id,
*       departure_airport TYPE /dmo/airport_from_id,
*       departure_airport_name TYPE /dmo/airport_name,
*       END OF st_connection.
*
*   TYPES tt_connection TYPE STANDARD TABLE OF st_connection
*                       WITH NON-UNIQUE KEY carrier_id connection_id.
*
*    DATA connections TYPE TABLE OF /dmo/connection.
*    DATA airports TYPE TABLE OF /dmo/airport.
*    DATA result_table TYPE tt_connection.
*
*SELECT from /dmo/airport
*       FIELDS *
*       INTO TABLE @airports.
*
*SELECT FROM /dmo/connection
*       FIELDS *
*       INTO TABLE @connections.
*
*       out->write( 'Connection TABLE' ).
*       out->write( '.....................' ).
*       out->write( connections ).
*       out->write( ' ' ).
*
*
*        out->write( 'Airports TABLE' ).
*       out->write( '.....................' ).
*       out->write( airports ).
*       out->write( ' ' ).
*
**     result_table = CORRESPONDING #( connections ). "Beispiel corresponding zuerst
*
* result_table = VALUE #( FOR connection IN connections        " here value #(constructor expression) builds new internal table
*                        ( carrier_id = connection-carrier_id
*                         connection_id = connection-connection_id
*                         departure_airport = connection-airport_from_id
*                         departure_airport_name = airports[ airport_id = connection-airport_from_id ]-name ) ).


*  Syntax wie wir Sie kennen.

*  LOOP AT connections into DATA(line).
*
*  APPEND VALUE #(
*                 carrier_id = line-carrier_id
*                  connection_id = line-connection_id
*                  departure_airport = line-airport_from_id
*                  departure_airport_name = airports[ airport_id = line-airport_from_id ]-name )
*
*                  TO result_table.
*
* ENDLOOP.

*     out->write( 'Result TABLE' ).
*       out->write( '.....................' ).
*
*      out->write( result_table ).
*    out->write( ' ' ).

* zusammen fassung von Tabellen inhalten

TYPES: BEGIN OF st_result,
       occupied TYPE /dmo/plane_seats_occupied,
       maximum TYPE /dmo/plane_seats_max,
       END OF st_result.

TYPES: BEGIN OF st_results_with_avg,
       occupied TYPE /dmo/plane_seats_occupied,
       maximum TYPE /dmo/plane_seats_max,
       average TYPE p LENGTH 16 DECIMALS 2,
       END OF st_results_with_avg.

DATA flights TYPE TABLE OF /dmo/flight.

SELECT FROM /dmo/flight
       FIELDS *
        INTO TABLe @flights.

 DATA sum TYPE i.

* so würde es mit einer Loop aussehen

*LOOP AT flights INTO DATA(line).
*
*sum = sum + line-seats_occupied.
*
*ENDLOOP.
*
*out->write( sum ).


*Besser aber mit Reduce
* Sometimes when you iterate over an internal table, you need to summarize information – to
*produce a sum or row count, for example.

sum = REDUCE #( INIT total = 0      " Reduce reduce the iteration on entire table on one elemnt
                FOR line IN flights
                NEXT total +=  line-seats_occupied ).
 out->write( 'Ergebnis ist ein scalaer Typ' ).
     out->write( '.....................' ).
      out->write( sum ).
  out->write( ' ' ).


* Reduzierung mit einer Struktur als Ergebnis - return value from resuction is ein structure

DATA(results) = reduce st_result( init totals TYPE st_result
                 FOR line in flights
                 next totals-occupied += line-seats_occupied
                 totals-maximum += line-seats_max ).

      out->write( 'Ergebnis ist ein scalaer Typ' ).
     out->write( '.....................' ).
      out->write( results ).
  out->write( ' ' ).

  DATA(results_with_avg) = reduce st_results_with_avg( init totals_avg TYPE st_results_with_avg count = 1
                 FOR line in flights
                 next totals_avg-occupied += line-seats_occupied
                 totals_avg-maximum += line-seats_max
                 totals_avg-average = totals_avg-occupied / count
                 count += 1 ).

      out->write( 'Ergebnis ist ein scalaer Typ' ).
     out->write( '.....................' ).
      out->write( results_with_avg ).
  out->write( ' ' ).

  ENDMETHOD.
ENDCLASS.
