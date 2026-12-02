*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_fahrzeuge definition ABSTRACT.   " declaring super class as abstract

*class lcl_fahrzeuge definition FINAL.  " final can not be instantiate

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

METHODS irgendetwas abstract.  " abstract methods only can declare in abstarct class und has no implementation

*METHODS irgendetwas Final.   " Final methods can not be allowed for Redefinition

  protected section.
    DATA hersteller TYPE string.    " Made protected to access variables outside of the class
    DATA typ TYPE string.
    DATA ps TYPE i.

  private section.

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
                          ( fahrzeugdaten = 'PS'  wert = ps ) ).
  endmethod.

endclass.


class  lcl_lkw definition INHERITING FROM lcl_fahrzeuge.   " Inheriting from the above class

        public section.

          METHODS constructor                "Neuen constructor mit subclass
            IMPORTING
              i_hersteller TYPE string
              i_typ TYPE string
              i_ps TYPE i
              i_ladung TYPE p.

          METHODS: irgendetwas REDEFINITION.            "we have to add REDEFINITION for abstarct implementation

Methods get_attributes REDEFINITION.        " Redefining methods

        protected section.



        private section.

            DATA ladung TYPE p DECIMALS 2.
      endclass.

      class lcl_lkw implementation.

  method constructor.

    super->constructor( i_hersteller = i_hersteller   " Mit super-> auf Oberklasse
                        i_typ = i_typ
                        i_ps = i_ps ).

    me->ladung = i_ladung.

  endmethod.

        method get_attributes.

*        1-option  Redefinition verwendet geschütze Attribute der Oberklasse

rt_attribute = VALUE #( ( fahrzeugdaten = 'Hersteller' wert = hersteller )
                         ( fahrzeugdaten = 'Typ'  wert = typ )
                          ( fahrzeugdaten = 'PS'  wert = ps )
                          ( fahrzeugdaten = 'Ladung'  wert = ladung ) ).

  endmethod.

  method irgendetwas.

  endmethod.

endclass.


class lcl_bus definition INHERITING FROM lcl_fahrzeuge.  " 2nd class inheriting from super class

  public section.
    METHODS constructor
      IMPORTING
        i_hersteller TYPE string
        i_typ TYPE string
        i_ps TYPE i
        i_sitze TYPE i.


    METHODS: irgendetwas REDEFINITION.  " we have to add this for implementation

METHODS get_attributes REDEFINITION.

  protected section.
  private section.

  DATA sitze TYPE i.

endclass.

class lcl_bus implementation.

  method constructor.

    super->constructor( i_hersteller = i_hersteller i_typ = i_typ i_ps = i_ps ).


    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps = i_ps.
    me->sitze = i_sitze.

  endmethod.

  method get_attributes.

* 2-option  Redefinition verwendet den Aufruf der Implementierung der Oberklasse

rt_attribute = super->get_attributes( ).

rt_attribute = VALUE #( BASE rt_attribute
                       ( fahrzeugdaten = 'Sitzplätze' wert = sitze ) ) .   " Here BASE inherited from super class to this class

  endmethod.

  method irgendetwas.

  endmethod.

endclass.
