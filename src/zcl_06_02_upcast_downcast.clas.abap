CLASS zcl_06_02_upcast_downcast DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_02_UPCAST_DOWNCAST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA tier TYPE REF TO lcl_tier. " superclass - "statisches Typ

  DATA hund TYPE REF TO lcl_hund.   "sub class

  DATA hund2 TYPE REf TO lcl_hund.

DATA katze TYPE REF TO lcl_katze.

hund = NEW #(  ).

"=========================
"UPCAST
"=====================

tier = hund.

tier->fressen(  ).  "Upcast Tier kann fressen aber nicht bellen, Tier ist nur ein lcl_tier

"=========================
"DOWNCAST
"=====================

*hund2 ?= tier.
*hund2->bellen(  ).
*hund2->fressen(  ).  " Downcast hund2 kann alle methoden zugreifen- bellen, fressen

hund2 ?= tier.

   hund2->bellen(  ).     " Downcast Der hund kann bellen

   katze = NEW #(  ).

   tier = katze.

   tier->fressen(  ).

   katze ?= tier.
   katze->schnurren(  ).

out->write( 'oha' ).

  ENDMETHOD.
ENDCLASS.
