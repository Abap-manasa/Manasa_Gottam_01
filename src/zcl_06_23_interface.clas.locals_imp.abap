*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

*class lcl_partner definition.
*
*  public section.
*  protected section.
*  private section.
*
*endclass.
*
*class lcl_partner implementation.
*
*endclass.

class lcl_rental definition.

  public section.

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

endclass.

class lcl_carrier definition.

  public section.

  METHODS constructor IMPORTING iv_name TYPE string.

    DATA mv_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_carrier implementation.

  method constructor.

  mv_name = iv_name.

  endmethod.

endclass.

