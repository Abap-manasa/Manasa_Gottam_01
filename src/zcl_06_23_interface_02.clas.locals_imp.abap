*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations



Interface lif_partner.  " Declaring Interface, kein METHOD und END METHOD UND PUBLIC SECTION

METHODS get_name RETURNING VALUE(rv_name) TYPE string.

ENDINTERFACE.

class lcl_rental definition.

  public section.

  INTERFACES lif_partner.   " declaration Interface in class to implement Interface methods-  No DEFINITION

DATA my_name TYPE string.

METHODS constructor
  IMPORTING
    iv_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_rental implementation.

  method constructor.

    me->my_name = iv_name.

  endmethod.

  method lif_partner~get_name.

 rv_name = my_name.

  endmethod.

endclass.

class lcl_carrier definition.

  public section.

   INTERFACES lif_partner.

  METHODS constructor IMPORTING iv_name TYPE string.

    DATA mv_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_carrier implementation.

  method constructor.

  mv_name = iv_name.

  endmethod.

  method lif_partner~get_name.

rv_name = mv_name.

  endmethod.

endclass.

