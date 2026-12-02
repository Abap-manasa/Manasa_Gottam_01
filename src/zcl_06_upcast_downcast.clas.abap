CLASS zcl_06_upcast_downcast DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_UPCAST_DOWNCAST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA go_vehicle TYPE REF TO lcl_vehicle. " superclass - "statisches Typ

  DATA go_truck TYPE REF TO lcl_truck.   "sub class

  DATA go_truck2 LIKE go_truck.

CREATE OBJECT go_truck.             "Instanz muss erst einmal erstellt werden, ansonsten kein zugriff

CREATE OBJECT go_vehicle.           " Vehicle ist kein AUTO

*  go_truck ?= go_vehicle.


* Normal kann auf alles einer klasse zugreifen

go_vehicle = go_truck.   "Upcast but not access of Truck- attributes or methods but view will be restricted.
                          "truck->vehicle
go_truck->a = 'a'.
go_truck->b = 'b'.
go_truck->c = 'c'.
go_truck->e = 'e'.
go_truck->get_make(  ).
go_truck->get_count(  ).
go_truck->get_cargo(  ).


*go_truck = go_vehicle.  " not possible bcoz syntaxfehler

go_truck = CAST #( go_vehicle ).

go_vehicle->a = 'a'.
go_vehicle->b = 'b'.
go_vehicle->c = 'c'.
go_vehicle->get_count(  ).
go_vehicle->get_make(  ).

go_truck2 ?= go_vehicle. "down cast view can be extended all can see

 IF go_vehicle IS INSTANCE OF lcl_truck.    " Is instance OF = Ist das Objekt wirklich ein TRUCK ? (Prüfung ?=
  go_truck2 ?= go_vehicle.                   " ?= Dann behandele as als Truck (Downcast)

go_truck2->a = 'a'.
go_truck2->b = 'b'.
go_truck2->c = 'c'.
go_truck2->e = 'e'.
go_truck2->get_make(  ).
go_truck2->get_count(  ).
go_truck2->get_cargo(  ).

     ENDIF.
     out->write( 'out' ).


  ENDMETHOD.
ENDCLASS.
