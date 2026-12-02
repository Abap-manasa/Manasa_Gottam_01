CLASS zcl_06_vehicle_inheritance_02 DEFINITION
  PUBLIC
  INHERITING FROM zcl_06_vehicle_inheritance_01
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS constructor
      IMPORTING
        i_hersteller TYPE string
        i_typ TYPE string
        i_ps TYPE i
        i_sitze TYPE i.

  METHODS get_attributes REDEFINITION.

  PROTECTED SECTION.

  PRIVATE SECTION.

  DATA sitze TYPE i.

ENDCLASS.



CLASS ZCL_06_VEHICLE_INHERITANCE_02 IMPLEMENTATION.


method constructor.

    super->constructor( i_hersteller = i_hersteller i_typ = i_typ i_ps = i_ps ).

    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps = i_ps.

    me->sitze = i_sitze.

  endmethod.


  method get_attributes.

* 2 Option: Die Neudefinition verwendet den Aufruf der Implementierung der Oberklasse

   rt_attribute = super->get_attributes(  ).

   rt_attribute = VALUE #( BASE rt_attribute
                         ( fahrzeugdaten = 'Sitzplätze'  wert = sitze ) ).


  endmethod.
ENDCLASS.
