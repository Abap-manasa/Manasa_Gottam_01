CLASS zcl_06_08_abschneid_rund_verh DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_08_ABSCHNEID_RUND_VERH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*Abschneiden und Runden verhindern

  DATA var_pack TYPE p LENGTH 3 DECIMALS 3.
  DATA var_pack2 TYPE p LENGTH 3 DECIMALS 3.

  var_pack = 1 / 4 .

 out->write( | 1 / 8  = { var_pack number = user } |  ). " Number = user ist eine Format option

 TRY.

  var_pack2 =  EXACT #( 1 / 8 ).  "  verhindern

  catch cx_sy_conversion_error.

 out->write( | 1 / 8 muss gerundet werden, Exact hat eine Ausnahme asugelöst  { var_pack2 } | ).

ENDTRY.
  ENDMETHOD.
ENDCLASS.
