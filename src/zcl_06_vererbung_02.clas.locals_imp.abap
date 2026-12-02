*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_fahrzeuge definition.

  public section.

  TYPES:BEGIN OF fs_attribute,       "Lokal struktur
        fahrzeugdaten TYPE string,
        wert TYPE string,
        END OF fs_attribute.

  TYPES ft_attribute TYPE SORTED TABLE OF fs_attribute      "Lokale Internal Table erstellt
                     WITH UNIQUE KEY fahrzeugdaten.


METHODS constructor
  IMPORTING
    i_hersteller TYPE string
    i_typ TYPE string
    i_ps TYPE i.


METHODS get_attributes RETURNING VALUE(rt_attribute) TYPE ft_attribute.

  protected section.
  private section.

  DATA hersteller TYPE string.
  DATA typ TYPE string.

  DATA ps TYPE i.  "added


endclass.

class lcl_fahrzeuge implementation.

  method constructor.

    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps = i_ps.

  endmethod.


  method get_attributes.

rt_attribute = VALUE #( ( fahrzeugdaten = 'Hersteller' wert = hersteller )
                         ( fahrzeugdaten = 'Typ'  wert = typ )
                          ( fahrzeugdaten = 'PS'  wert = typ ) ).
  endmethod.

endclass.


class  lcl_lkw definition INHERITING FROM lcl_fahrzeuge.   " Inheriting from the above class

        public section.
        protected section.
        private section.

      endclass.

      class lcl_lkw implementation.

      endclass.
