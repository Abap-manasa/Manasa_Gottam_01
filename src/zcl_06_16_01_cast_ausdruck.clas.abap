CLASS zcl_06_16_01_cast_ausdruck DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_16_01_CAST_AUSDRUCK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


*    SELECT FROM /dmo/carrier
*         FIELDS carrier_id,
*         10 as c,
*         'Demo-1' AS a,
*         'Demo-2' AS b
*
*  where carrier_id = 'AA'
*  INTO TABLE @DATA(result).
*
*  out->write( result ).

*SELECT SINGLE FROM /dmo/connection
*   FIELDS airport_from_id,
*
*     `Demo-1` AS demo_1,
*     `Demo-2`  AS demo_2,
*     '123' && '567' As kette,
*
*     CAST( '123456' AS CHAR( 6 ) ) AS banane,
*     CAST( '123456' AS FLTP ) AS birne,
*     CAST( '123456' AS DEC( 10,2 ) ) AS dec_info
*
*  INTO  @DATA(result).
*  out->write( result ).



*SELECT SINGLE FROM /dmo/connection
*   FIELDS '20261110' AS CHAR_8,
*
*     CAST( '20261110' AS CHAR( 4 ) ) AS char_4,
*    CAST( '20261110' AS FLTP ) AS fltp,
*    CAST( '20261110' AS DEC( 10,2 ) ) AS dec_10_2,
*    CAST( '20261110' AS INT4 ) AS integer,
*    CAST( '20261110' AS DATs ) AS date
*
*  INTO  @DATA(result).
*
*  out->write( result ).



*SELECT FROM /dmo/customer
*
*FIELDS customer_id,
*        title,
*      CASE title
*        WHEN 'Mr.' THEN 'Herr'
*        WHEN 'MRS.' THEN 'Frau'
*        ELSE ' '
*       END As title_DE
*
*  Where country_code = 'AT'
*   INTO TABLE @DATA(result_sample).
*
*   out->write( result_sample ).



*SELECT FROM /dmo/flight
*       FIELDS flight_date,
*              seats_max,
*              seats_occupied,
*     CASE
*     WHEN seats_occupied < seats_max THEN 'Sitzplätze verfügbar'
*     WHEN seats_occupied = seats_max THEN 'Voll ausgebuchtr'
*     WHEN seats_occupied > seats_max THEN 'Überbucht'
*
*     ELSE 'Dasist uninteressant'
*     END as buchungs_status
*
*
*     WHERE carrier_id = 'LH' AND connection_id = 0400
*
*     INTO TABLE @DATA(result_complex).
*
*     out->write( result_complex ).


*  Arizthmetic expressions for FLTp- float, dec- decimal in ABAP SQL

*SELECT FROM /dmo/flight
*   FIELDS seats_max,
*          seats_occupied,
*          seats_max - seats_occupied AS sitze_verfuegbar,
*
*          CAST(
*          ( CAST( seats_occupied AS FLTP )
*          * CAST( 100 AS FLTP )
*           ) / CAST( seats_max AS FLTP ) AS DEC( 10,2 ) ) AS percentage_dec,
*
*            CAST(
*          ( CAST( seats_occupied AS FLTP )
*          * CAST( 100 AS FLTP )
*           ) / CAST( seats_max AS FLTP ) AS DEC( 10,2 ) ) AS percentage_fltp
*
*           WHERE carrier_id = 'LH'
*  INTO TABLE @DATA(result_complex).
*   out->write( result_complex ).


* Numeric functions

*SELECT FROM /dmo/flight
*FIELDS seats_max,
*       seats_occupied,
*
*       ( CAST( seats_occupied AS FLTP )
*         * CAST( 100 AS FLTP )
*         ) / CAST( seats_max AS FLTP ) AS percentage_fltp,
*
*         div( seats_occupied * 100 , seats_max ) As percentage_int,
*
*         division( seats_occupied * 100 , seats_max , 2 )  As percentage_dec
*
*         WHERE carrier_id = 'LH'
*
*INTO TABLE @DATA(result_complex).
*
*  out->write( result_complex ).



* string processing functions

*SELECT FROM /dmo/customer
*       FIELDS customer_id,
*
*       street && ',' && ' ' && postal_code && ' ' && city AS address_expr,
*
*       concat( street,
*                   concat_with_space( ',',
*                                    concat_with_space( postal_code,
*                                                       upper( city ),
*                                                        1 ), 1 ) ) AS adress_func
*
*
*           WHERE country_code = 'ES'
*           INTO table @DATA(result_concat).
*
*           out->write( result_concat ).

*string extracting functions left,right,substring

SELECT FROM /dmo/flight
FIELDS flight_date,
CAST( flight_date as CHAR( 8 ) ) AS flight_date_raw,

left( flight_date, 4 ) As Jahr,  " from left 2 digits
right( flight_date, 2 ) As Tag,  " right from 2 digits
substring( flight_date, 5, 2 ) As Month   " offset & length

WHERE carrier_id = 'LH'
AND connection_id = '0400'
INTO TABLE @DATA(result_substring).

out->write( result_substring ).
  ENDMETHOD.
ENDCLASS.
