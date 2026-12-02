CLASS zcl_06_22_auth_check DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_22_auth_check IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

*  Explicit check using AUTHORITY-CHECK statement

     AUTHORITY-CHECK OBJECT '/DMO/TRVL'     " based upon access control Z06_AIRPORTS
                     ID 'DMO/CNTRY'  FIELD 'DE'
                     ID 'ACTVT' FIELD '03'.


     AUTHORITY-CHECK OBJECT '/DMO/TRVL'     " based upon access control Z06_AIRPORTS
                     ID 'DMO/CNTRY'  FIELD 'US'
                     ID 'ACTVT' FIELD '03'.


   IF sy-subrc <> 0.
   out->write( 'Anzeige Berechtigung für Land US' ).

   ELSE.
   out->write( 'Keine AnzeigeBerechtigung für Land DE' ).

   ENDIF.

  ENDMETHOD.
ENDCLASS.
