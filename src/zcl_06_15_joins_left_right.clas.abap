CLASS zcl_06_15_joins_left_right DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_15_JOINS_LEFT_RIGHT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


* Left outer join

*SELECT FROM /dmo/carrier As ca
*LEFT OUTER JOIN /dmo/connection As co
*ON ca~carrier_id = co~carrier_id
*FIELDS ca~carrier_id,
*       name AS carrier_name,
*       connection_id,
*       airport_from_id,
*       airport_to_id,
*       currency_code
* WHERE ca~currency_code = 'EUR'
*
* INTO TABLE @DATA(lj_result).

* out->write( lj_result ).


* nested - geschachtekt Joins - 2 DATA sources

*SELECT FROM /dmo/carrier As ca
*Left outer join /dmo/connection as co
*on ca~carrier_id = co~carrier_id
*
*fields ca~carrier_id,
*       name as carrier_name,
*       connection_id,
*       airport_from_id,
*       airport_to_id,
*       currency_code
* where ca~currency_code = 'eur'
*
* into table @data(lj_result).
*
* out->write( lj_result ).

*  3 Datasources
*
*SELECT FROM ( /dmo/carrier As ca
*Left outer join /dmo/connection as co
*on ca~carrier_id = co~carrier_id )
*
*LEFT outer join /dmo/airport as ap
*on co~airport_from_id = ap~airport_id
*
*fields ca~carrier_id,
*       ca~name as carrier_name,
*       connection_id,
*       airport_from_id,
*       airport_to_id,
*       ap~city,
*       currency_code
*
* where ca~currency_code = 'EUR'
*
* Into table @data(lj_result).
*
* out->write( lj_result ).

* 4 data sources - joins brackets usage added left always.  Brackets are very important especially in nested joins

SELECT FROM ( ( /dmo/carrier As ca
Left outer join /dmo/connection as co
on ca~carrier_id = co~carrier_id )

LEFT outer join /dmo/airport as ap
on co~airport_from_id = ap~airport_id )

LEFT outer join /dmo/airport as apt
on co~airport_to_id = apt~airport_id

fields ca~carrier_id,
       ca~name as carrier_name,
       connection_id,
       airport_from_id,
       airport_to_id,
       ap~city,
       apt~city AS TO_City,   " here same column (city) from same table so we use Alias name
       currency_code

 where ca~currency_code = 'EUR'

 Into table @data(lj_result).

 out->write( lj_result ).
  ENDMETHOD.
ENDCLASS.
