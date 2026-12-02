*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_fahrzeuge definition.

  public section.

  TYPES:BEGIN OF fs_attribute,       "Lokal struktur
        name TYPE string,
        value TYPE string,
        END OF fs_attribute.

  TYPES ft_attribute TYPE SORTED TABLE OF fs_attribute      "Lokale Internal Table erstellt
                     WITH UNIQUE KEY name.


  METHODS constructor                                "constructor Methode erstellt
    IMPORTING
      i_hersteller TYPE string
      i_typ TYPE string.


METHODS get_attributes RETURNING VALUE(rt_attribute) TYPE ft_attribute.

  protected section.
  private section.

  DATA hersteller TYPE string.
  DATA typ TYPE string.


endclass.

class lcl_fahrzeuge implementation.

  method constructor.

    me->hersteller = i_hersteller.
    me->typ = i_typ.

  endmethod.

  method get_attributes.

rt_attribute = VALUE #( ( name = 'Hersteller' value = hersteller )
                         ( name = typ  value = typ ) ).

  endmethod.

endclass.
