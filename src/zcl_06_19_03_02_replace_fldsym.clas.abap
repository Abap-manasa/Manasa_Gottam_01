CLASS zcl_06_19_03_02_replace_fldsym DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_19_03_02_REPLACE_FLDSYM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Struktur ertsellen

TYPES: BEGIN OF st_carrier,
       carrier_id   TYPE /dmo/carrier_id,
       currency_code TYPE /dmo/carrier-currency_code,
       END OF st_carrier.

*  Standard Table auf die Struktur

 DATA carriers TYPE STANDARD TABLE OF st_carrier with NON-UNIQUE KEY carrier_id.

*  Arbeitsbereich oder Workarea erstellen

DATA carrier LIKE LINE OF carriers.

*  Struktur füllen

* 1. Beispiel

carrier-carrier_id = 'AA'.
carrier-currency_code = 'USD'.

APPEND carrier TO carriers.

* Oder mitValue

carrier = VALUE #( carrier_id = 'LH'
                    currency_code = 'EUR' ).


APPEND carrier TO carriers.

carrier = VALUE #( carrier_id = 'JL'
                    currency_code = 'JPY' ).


APPEND carrier TO carriers.

* Using FIELD SYMBOLS - if any changes happens in work area before copying into ITAB

FIELD-SYMBOLS <carrier> LIKE LINE OF carriers.   "Field symbol is a pointer that knows the memory address of a
                                                   "different object and allows you to manipulate that object

*LOOP At carriers INTO carrier.

LOOP AT carriers Assigning <carrier>.

<carrier>-currency_code = 'USD'.    "affetcs all rows


*MODIFY carriers FROM carrier.          " dont need to modify since we are directly copying in ITAB

ENDLOOP.

out->write( '.......................................' ).
out->write( carriers ).

* change the contents of the work area before copying them back into the
* internal table using the MODIFY statement.

  ENDMETHOD.
ENDCLASS.
