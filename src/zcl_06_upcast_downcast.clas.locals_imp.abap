*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_vehicle definition.

  public section.

  DATA a VALUE 'a'.
  DATA b VALUE 'b'.
   DATA c VALUE 'c'.

   METHODS get_make.

   METHODS get_count.

  protected section.

  private section.
 DATA d VALUE 'd'.

endclass.

class lcl_vehicle implementation.

  method get_count.

  DATA test TYPE string VALUE 'get_count'.

  endmethod.

  method get_make.
  DATA test TYPE string VALUE 'get_make'.

  endmethod.

endclass.

class lcl_truck definition INHERITING FROM lcl_vehicle. " Truck erbt alles aus der Oberklasse

  public section.

  DATA e VALUE 'e'.

  METHODS get_cargo.

  protected section.

  private section.

  DATA f value 'f'.

endclass.

class lcl_truck implementation.

  method get_cargo.


  endmethod.

endclass.
