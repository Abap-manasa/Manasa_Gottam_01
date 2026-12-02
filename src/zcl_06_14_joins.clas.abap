CLASS zcl_06_14_joins DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_14_JOINS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.




*  SELECT SINGLE FROM /dmo/carrier
*  FIELDS carrier_id, name, currency_code
*  where carrier_id = 'LH'
*  INTO @DATA(ls_result).
*
*  out->write( ls_result ).
*
*
*   SELECT SINGLE FROM /dmo/connection
*  FIELDS carrier_id, connection_id, airport_from_id,airport_to_id
*  where carrier_id = 'LH'
*  INTO @DATA(ls_result1).
*
*  out->write( ls_result1 ).

* combinations of 2 tables DATA using Inner JOINS.
*SELECT FROM /dmo/carrier As ca
*INNER JOIN /dmo/connection As co      "with AS aliasnames will declare.
*ON ca~carrier_id = co~carrier_id               " Join Bedingung
*FIELDS ca~carrier_id,
*       ca~name AS carrier_name,
*       co~connection_id,
*       co~airport_from_id,
*       co~airport_to_id,
*       ca~currency_code
* WHERE ca~currency_code = 'EUR'
*
* INTO @DATA(lj_result).
*
* out->write( lj_result ).
* ENDSELECT.

* we are declaring values having only one time in single table

*SELECT FROM /dmo/carrier As ca
*INNER JOIN /dmo/connection As co      "with AS aliasnames will declare.
*ON ca~carrier_id = co~carrier_id   " Join Bedingung
*FIELDS ca~carrier_id,         " here carrier_id value is there in both tables
*       name AS carrier_name,
*       connection_id,
*       airport_from_id,
*       airport_to_id,
*       currency_code                     " here carriername,connectionid,airportfromid,airporttoid,currencycode values are only one time in single table
*
* WHERE ca~currency_code = 'USD'
*
** INTO @DATA(lj_result).
*INTO TABLE @DATA(lj_result).
*
* out->write( lj_result ).
* ENDSELECT.              "if we are capturing results in TABLE ENDSELECT is not required  & also performing loop for retrieving more values


* Beispiel Erforderliche Aliase in self Joins

SELECT FROM /dmo/connection as a
INNER JOIN /dmo/connection as b
on a~airport_to_id = b~airport_from_id   " join bedingung
   AND a~airport_from_id <> b~airport_to_id "exclude return flights

   FIELDS a~airport_from_id,
   concat_with_space( a~carrier_id,a~connection_id, 1 ) As Erster_flug,

  a~airport_to_id  AS ueber_airport_id,
   concat_with_space( b~carrier_id, b~connection_id, 1 ) As Zweiter_flug,

   b~airport_to_id
   WHERE a~airport_from_id = 'FRA'

   INTO TABLE @DATA(lj_result).

out->write( lj_result ).





  ENDMETHOD.
ENDCLASS.
