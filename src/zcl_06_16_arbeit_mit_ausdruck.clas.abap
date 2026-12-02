CLASS zcl_06_16_arbeit_mit_ausdruck DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_16_ARBEIT_MIT_AUSDRUCK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

CONSTANTS c_number TYPE i VALUE 12345.

SELECT FROM /dmo/carrier   "currently 16 values in this table. instead it displays same no of this below fields

FIELDS 'Hello' AS character,
          1 As integer1,
          -1 as integer2,

  @c_number AS Konstante       "@bei konstanten obligatorisch

  INTO TABLE @DATA(result).

  out->write( result ).  " 16 entries will display according to carrier table have 16 values

  ENDMETHOD.
ENDCLASS.
