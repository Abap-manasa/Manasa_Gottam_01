CLASS zcl_06_vehicle_inheritance_01 DEFINITION
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.

TYPES: Begin OF fs_attribute,                              " Lokale Struktur erstellt
          fahrzeugdaten TYPE string,
          wert TYPE string,
          END OF fs_attribute.

   TYPES ft_attribute TYPE SORTED TABLE OF fs_attribute       " Lokale ITAB erstellt
                      WITH UNIQUE KEY fahrzeugdaten.

   METHODS constructor                                        " Constructor Methode erstellt
     IMPORTING
       i_hersteller TYPE string
       i_typ TYPE string
       i_ps  TYPE i.

    METHODS get_attributes RETURNING VALUE(rt_attribute) TYPE ft_attribute.



  protected section.

    DATA hersteller TYPE string.
    DATA typ        TYPE string.
    DATA ps         TYPE i.

  private section.

ENDCLASS.



CLASS ZCL_06_VEHICLE_INHERITANCE_01 IMPLEMENTATION.


method constructor.

    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps  = i_ps.

  endmethod.


  method get_attributes.

     rt_attribute = value #( ( fahrzeugdaten = 'Hersteller'   wert = hersteller )
                             ( fahrzeugdaten = 'Typ'          wert = typ        )
                             ( fahrzeugdaten = 'PS'           wert = ps         ) ).

  endmethod.
ENDCLASS.
