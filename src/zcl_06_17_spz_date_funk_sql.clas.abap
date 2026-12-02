CLASS zcl_06_17_spz_date_funk_sql DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_17_SPZ_DATE_FUNK_SQL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* 1.  Sql Generic functions for date, time

*  SELECT FROM /dmo/travel
*  FIELDS begin_date,
*         end_date,
*         is_valid( begin_date )  AS valid_date,
*
*         add_days( begin_date, 7 )   As add_7_days,
*         add_months( begin_date, 3 ) As add_3_month,
*         days_between( begin_date, end_date ) As duration,
*
*         weekday( begin_date ) As weekday,
*         extract_month( begin_date ) As month,
*         dayname( begin_date ) As day_name
*
*         WHERE days_between( begin_date, end_date ) > 10
*
*         INTO TABLE @DATA(result_data).
*
*         out->write( result_data ).

* 2. ABAP SQL Conversion Functions with DATS, TIMS

*  3. UNIT conversion- convert quanity from source to target

* 4. currency_converion- exchanges the currency to the same amount of another currency on specific date

DATA(heute) = cl_abap_context_info=>get_system_date(  ).

SELECT FROM /dmo/travel
       FIELDS total_price,
              currency_code,

              currency_conversion( amount = total_price,
                                   source_currency = currency_code,
                                   target_currency = 'EUR',
                                   exchange_rate_date = @heute ) As total_price_eur

             WHERE customer_id = '000001' AND currency_code = 'USD'

                        INTO TABLE @DATA(result_currency).
                out->write( result_currency ).
  ENDMETHOD.
ENDCLASS.
