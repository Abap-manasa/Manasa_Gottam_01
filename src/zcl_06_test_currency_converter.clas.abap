CLASS zcl_06_test_currency_converter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_oo_adt_classrun.


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_TEST_CURRENCY_CONVERTER IMPLEMENTATION.


 METHOD if_oo_adt_classrun~main.

*DATA(converter) = NEW zcl_06_currency_converter( ).

    " Reisen aus der Datenbank lesen
    SELECT FROM /dmo/travel
      FIELDS total_price,
             currency_code
      WHERE customer_id = '0000002'
        AND currency_code <> 'EUR'
      INTO TABLE @DATA(result_currency).

    " Jede Reise einzeln umrechnen
    LOOP AT result_currency ASSIGNING FIELD-SYMBOL(<travel>).

      DATA(error_text) = VALUE string( ).

*  DATA(result_eur) = converter->convert(
*        EXPORTING
*          amount      = CONV decfloat34( <travel>-total_price )
*          source_curr = <travel>-currency_code
*          target_curr = 'EUR'
*        IMPORTING
*          error_text  = error_text
*      ).

      " Ergebnis oder Fehlermeldung ausgeben
      IF error_text IS NOT INITIAL.

        out->write( error_text ).

      ELSE.

        out->write(
          |Original: { <travel>-total_price } { <travel>-currency_code }|
        ).

*        out->write(
*          |Umgerechnet: { result_eur } EUR|
*        ).

      ENDIF.

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
