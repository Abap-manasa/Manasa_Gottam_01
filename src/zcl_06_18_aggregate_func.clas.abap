CLASS zcl_06_18_aggregate_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_18_AGGREGATE_FUNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  select from /dmo/flight
*          FIELDS
*          carrier_id,
*          connection_id,
*          flight_date,
*          seats_max - seats_occupied AS Sitze
*
*    WHERE carrier_id = 'AA'
*
*    ORDER BY seats_max - seats_occupied DESCENDING,
*              flight_date ASCENDING
*
*    INTO TABLE @DATA(resultsitze).
*
*    out->write( resultsitze ).

* 2 -mit distinct

* select from /dmo/flight
*          FIELDS DISTINCT
*          carrier_id,
*          connection_id
**          flight_date,
**          seats_max - seats_occupied AS Sitze
*
*    WHERE carrier_id = 'LH'
*
**    ORDER BY seats_max - seats_occupied DESCENDING,
**              flight_date ASCENDING
*
*    INTO TABLE @DATA(resultsitze).
*
*    out->write( resultsitze ).

* 3- Mit aggregate functions


Select from /dmo/connection
       FIELDS carrier_id,
              connection_id,
              airport_from_id,
              distance

  WHERE carrier_id = 'LH'

  INTO TABLE @DATA(result).

  SELECT FROM /dmo/connection
  FIELDS carrier_id, connection_id, airport_from_id,airport_to_id,
         MIN( distance ) as min_dist,
         MAX( distance ) as max_dist,
         SUM( distance ) as sum_dist,
*         AVG( distance as fltp ) AS
         CAST( AVG( distance AS fltp ) AS DEC ) AS avg_dist,
          count( * ) AS count,
          count( Distinct airport_from_id ) AS count_dist_airpfrom

*          WHERE carrier_id = 'LH'

          GROUP BY carrier_id, connection_id, airport_from_id,airport_to_id " we have to specify all fields in Group By clause its mandatory
           INTO TABLE @DATA(result_avg).

           out->write( result_avg ).
  ENDMETHOD.
ENDCLASS.
