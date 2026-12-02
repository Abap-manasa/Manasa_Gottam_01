*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_tier definition.

  public section.


   METHODS fressen.
   CLASS-DATA table TYPE TABLE OF string.



  protected section.

  private section.


endclass.

class lcl_tier implementation.

  method fressen.

 DATA text TYPE string VALUE 'Das Tier frisst'.   " Dies wird beim erstellen eine Objektes ausgelöst
  APPEND text to table.

  endmethod.

endclass.

class lcl_hund definition INHERITING FROM lcl_tier. " Truck erbt alles aus der Oberklasse

  public section.

  METHODS bellen.

  protected section.

  private section.


endclass.

class lcl_hund implementation.

  method bellen.

 DATA text TYPE string VALUE 'Der Hund bellt'.      " Dies wird beim erstellen eine Objektes ausgelöst
  APPEND text to table.

  endmethod.

endclass.

class lcl_katze definition INHERITING FROM lcl_tier.

  public section.
  METHODS schnurren.

  protected section.
  private section.

endclass.

class lcl_katze implementation.

  method schnurren.

DATA text TYPE string VALUE 'Die Katze schnurrt'.      " Dies wird beim erstellen eine Objektes ausgelöst
  APPEND text to table.

   Loop AT table into DATA(tabelle).

*   out->write( tabelle ).

  ENDLOOP.

  endmethod.



endclass.
