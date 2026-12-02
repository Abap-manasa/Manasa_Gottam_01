CLASS zcl_06_07_typkonv_impliz_erzw DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_07_TYPKONV_IMPLIZ_ERZW IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA var TYPE c LENGTH 10.

*lcl_class=>do_something(var). " Fehler var hat den TYP C und ist Inkomatibel mit dem Parameter

*lcl_class=>do_something( i_string = conv #( var ) ).

  ENDMETHOD.
ENDCLASS.
