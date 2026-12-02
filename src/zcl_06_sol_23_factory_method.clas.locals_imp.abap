*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
*CLASS lcl_flight DEFINITION CREATE PRIVATE.      " Übung 19

INTERFACE lif_output.                             " Übung 21

  TYPES t_output TYPE string.
  TYPES tt_output TYPE STANDARD TABLE OF t_output
                  WITH NON-UNIQUE DEFAULT KEY.

  METHODS get_output RETURNING VALUE(r_result) TYPE tt_output.           " Übung 21

ENDINTERFACE.

CLASS lcl_flight DEFINITION ABSTRACT.

  PUBLIC SECTION.

    INTERFACES lif_output.                       " Übung 21
    ALIASES get_output for lif_output~get_output.   "Übung 22

    METHODS constructor                          " Übung 19 aus lcl_passenger kopiert
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.




    TYPES: tab TYPE STANDARD TABLE OF REF TO lcl_flight WITH DEFAULT KEY,  " Übung 20


           BEGIN OF st_connection_details,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             departure_time  TYPE /dmo/flight_departure_time,
             arrival_time    TYPE /dmo/flight_departure_time,
             duration        TYPE i,
           END OF st_connection_details.

    DATA carrier_id    TYPE /dmo/carrier_id       READ-ONLY.
    DATA connection_id TYPE /dmo/connection_id    READ-ONLY.
    DATA flight_date   TYPE /dmo/flight_date      READ-ONLY.

    METHODS: get_connection_details
      RETURNING
        VALUE(r_result) TYPE st_connection_details.

  PROTECTED SECTION.

    DATA planetype TYPE /dmo/plane_type_id.
    DATA connection_details TYPE st_connection_details.

    METHODS get_description                      " making protected Übung 22
      RETURNING
        VALUE(r_result) TYPE string_table.

  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_flight IMPLEMENTATION.

  METHOD get_connection_details.
    r_result = me->connection_details.
  ENDMETHOD.

  METHOD get_description.          "Alles Übung 19

    DATA txt TYPE string.

    txt = 'Flight &carrid& &connid& on &date& from &from& to &to&'(005).

    txt = replace( val = txt sub = '&carrid&' with = carrier_id ).
    txt = replace( val = txt sub = '&connid&' with = connection_id ).
    txt = replace( val = txt sub = '&date&' with = |{ flight_date DATE = USER }| ).
    txt = replace( val = txt sub = '&from&' with = connection_details-airport_from_id ).
    txt = replace( val = txt sub = '&to&' with = connection_details-airport_to_id ).

    APPEND txt TO r_result.
    APPEND |{ 'Planetype:'(006) }      { planetype  } | TO r_result.

  ENDMETHOD.

  METHOD constructor.
    me->carrier_id = i_carrier_id.
    me->connection_id = i_connection_id.
    me->flight_date = i_flight_date.
  ENDMETHOD.

  METHOD lif_output~get_output.                    " Übung 21
       r_result = get_description(  ).
  ENDMETHOD.

ENDCLASS.

CLASS lcl_passenger_flight DEFINITION INHERITING FROM lcl_flight .

  PUBLIC SECTION.


    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.



    TYPES
      tt_flights TYPE STANDARD TABLE OF REF TO lcl_passenger_flight WITH DEFAULT KEY.



    METHODS
      get_free_seats
        RETURNING
          VALUE(r_result) TYPE i.

*    METHODS                                      " Übung 19
*      get_description RETURNING VALUE(r_result) TYPE string_table.


    CLASS-METHODS class_constructor.
    CLASS-METHODS
      get_flights_by_carrier
        IMPORTING
          i_carrier_id    TYPE /dmo/carrier_id
        RETURNING
          VALUE(r_result) TYPE tt_flights.

  PROTECTED SECTION.

      METHODS get_description REDEFINITION.         "Übung 22
  PRIVATE SECTION.



    DATA seats_max  TYPE /dmo/plane_seats_max.
    DATA seats_occ  TYPE /dmo/plane_seats_occupied.
    DATA seats_free TYPE i.

    DATA price TYPE /dmo/flight_price.

    CONSTANTS currency TYPE /dmo/currency_code VALUE 'EUR'.



    TYPES: BEGIN OF st_flights_buffer,
             carrier_id     TYPE /lrn/passflight-carrier_id,
             connection_id  TYPE /lrn/passflight-connection_id,
             flight_date    TYPE /lrn/passflight-flight_date,
             plane_type_id  TYPE /lrn/passflight-plane_type_id,
             seats_max      TYPE /lrn/passflight-seats_max,
             seats_occupied TYPE /lrn/passflight-seats_occupied,
             seats_free     TYPE i,                                " Übung 11
             price          TYPE /lrn/passflight-price,
             currency_code  TYPE /lrn/passflight-currency_code,
           END OF st_flights_buffer.

*    CLASS-DATA: flights_buffer TYPE TABLE OF st_flights_buffer.       " Übung 16
*     CLASS-DATA: flights_buffer                                           " Übung 16 / übung 17
*                 TYPE SORTED TABLE OF st_flights_buffer
*                 WITH NON-UNIQUE Key carrier_id connection_id flight_date.
    CLASS-DATA: flights_buffer                                              " Übung 17
                 TYPE HASHED TABLE OF st_flights_buffer
                 WITH UNIQUE KEY carrier_id connection_id flight_date
                 WITH NON-UNIQUE SORTED KEY sk_carrier COMPONENTS carrier_id.  " Übung 17

    TYPES:
      BEGIN OF st_connections_buffer,
        carrier_id      TYPE /dmo/carrier_id,
        connection_id   TYPE /dmo/connection_id,
        airport_from_id TYPE /dmo/airport_from_id,
        airport_to_id   TYPE /dmo/airport_to_id,
        departure_time  TYPE /dmo/flight_departure_time,
        arrival_time    TYPE /dmo/flight_departure_time,
        timzone_from    TYPE timezone,                              " Übung 10
        timzone_to      TYPE timezone,
        duration        TYPE i,
      END OF st_connections_buffer.

*    CLASS-DATA: connections_buffer TYPE TABLE OF st_connections_buffer.  " Ubung 16
    CLASS-DATA: connections_buffer                                       " Übung 16
                TYPE HASHED TABLE OF st_connections_buffer
                WITH UNIQUE KEY carrier_id connection_id..


ENDCLASS.


CLASS lcl_passenger_flight IMPLEMENTATION.

  METHOD class_constructor.

*    SELECT
*        FROM /lrn/airport                          " übung 7   " Danach Übung 10
*      FIELDS airport_id, timzone
*        INTO TABLE @DATA(airports).

    DATA(today) = cl_abap_context_info=>get_system_date( ).   " Übung 12 versetzen vor die Select Anweisung


    SELECT
        FROM /DMO/connection AS c             " Übung 10
*             RIGHT OUTER JOIN /lrn/airport AS f   " Right Outer ergibt Fehler ITAB LINE NOT found
         LEFT OUTER JOIN /lrn/airport AS f
        ON    c~airport_from_id = f~airport_id
         LEFT OUTER JOIN /lrn/airport AS t
        ON    c~airport_to_id = t~airport_id
      FIELDS carrier_id, connection_id,
             airport_from_id, airport_to_id, departure_time, arrival_time,
             f~timzone AS timezone_from,
             t~timzone AS timezone_to,
             div(                              " Übung 12
             tstmp_seconds_between(
                   tstmp1 = dats_tims_to_tstmp(
                            date = @today,
                            time = c~departure_time,
                            tzone = f~timzone ),
                   tstmp2 = dats_tims_to_tstmp(
                            date = @today,
                            time = c~arrival_time,
                            tzone = t~timzone ) )
                            , 60 ) AS duration

        INTO TABLE @connections_buffer.

*   DATA(today) = cl_abap_context_info=>get_system_date(  ).   " Übung 7

** Übung 12 diesen Loop Kommentarzeichnen mit *

*    LOOP AT connections_buffer INTO DATA(connection). " Übung 7
*
*      CONVERT DATE today    " Alles Übung 7
*              TIME connection-departure_time
**              TIME ZONE airports[ airport_id = connection-airport_from_id ]-timzone   " Übung 10
*              TIME ZONE connection-timzone_from         "übung 10
*              INTO UTCLONG DATA(departure_utclong).
*
*      CONVERT DATE today
*              TIME connection-arrival_time
**              TIME ZONE airports[ airport_id = connection-airport_to_id ]-timzone     " Übung 10
*              TIME ZONE connection-timzone_to
*              INTO UTCLONG DATA(arrival_utclong).
*
*      connection-duration = utclong_diff(  high = arrival_utclong
*                                            low = departure_utclong ) / 60.
*
*      MODIFY connections_buffer FROM connection TRANSPORTING duration.
*
*    ENDLOOP.

  ENDMETHOD.

  METHOD get_flights_by_carrier.

* Übung 14 IF Anweisung

    IF NOT line_exists(  flights_buffer[ KEY sk_carrier                 " Übung 17
                             COMPONENTS carrier_id = i_carrier_id ] ).  " Übung 17

      SELECT
        FROM /lrn/passflight
      FIELDS carrier_id, connection_id, flight_date,
             plane_type_id, seats_max, seats_occupied,
             seats_max - seats_occupied AS seats_free,     " Übung 11
*           price, currency_code                         " Übung 12 7
              currency_conversion(
                amount               = price,
                source_currency      = currency_code,
                target_currency      = @currency,
                exchange_rate_date = flight_date,
                on_error = @sql_currency_conversion=>c_on_error-set_to_null
                ) AS price,
               @currency AS currency_code

       WHERE carrier_id    = @i_carrier_id
*     ORDER BY flight_date ASCENDING             " Übung 13  " Kommentieren  Übung 14
*     INTO TABLE @flights_buffer.               " Übung 14
       APPENDING TABLE @flights_buffer.           " Übung 14

* Übung 14
*     SORT flights_buffer BY carrier_id connection_id flight_date.  " Übung 16 ohne sternchen Fehler mit sort
*     DELETE ADJACENT DUPLICATES FROM flights_buffer       " Später wieder Kommentieren Übung 14
*     COMPARING carrier_id connection_id flight_date.

    ENDIF.


*    LOOP AT flights_buffer INTO DATA(flight)   " Übung 14 Aufgabe 3 später kommentieren
*
*    WHERE carrier_id = i_carrier_id.           " Übung 14
*
*      APPEND NEW lcl_passenger_flight( i_carrier_id    = flight-carrier_id
*                                       i_connection_id = flight-connection_id
*                                       i_flight_date   = flight-flight_date )
*              TO r_result.
*    ENDLOOP.

*    r_result = VALUE #(                         " Übung 14 Aufgabe 3 " Später Übung 15 mit * kommentieren
*                 FOR flight IN flights_buffer

    r_result = VALUE #(                            " Übung 15
                 FOR <flight> IN flights_buffer

                 USING KEY sk_carrier              " Übung 17

              WHERE ( carrier_id = i_carrier_id )
*                (
*                 NEW lcl_passenger_flight(
*                        i_carrier_id = flight-carrier_id
*                        i_connection_id = flight-connection_id
*                        i_flight_date = flight-flight_date
*                        )
*                       )
*                      ).

                  ( NEW lcl_passenger_flight(                       " Übung 15
                        i_carrier_id = <flight>-carrier_id
                        i_connection_id = <flight>-connection_id
                        i_flight_date = <flight>-flight_date
                       )
                      )
                     ).

  ENDMETHOD.


  METHOD constructor.
    super->constructor(
          i_carrier_id    = i_carrier_id
          i_connection_id = i_connection_id
          i_flight_date   = i_flight_date ).                                       " Übung 19

    TRY.

        DATA(flight_raw) = flights_buffer[ carrier_id = i_carrier_id
                                           connection_id = i_connection_id
                                           flight_date = i_flight_date ].
      CATCH cx_root.

        SELECT SINGLE
          FROM /lrn/passflight
        FIELDS plane_type_id,
               seats_max, seats_occupied,
               seats_max - seats_occupied AS seats_free,     " Übung 11
*               price,                                       " Übung 12

               currency_conversion(
                 amount             = price,
                 source_currency    = currency_code,
                 target_currency    = @currency,
                 exchange_rate_date = flight_date,
                 on_error = @sql_currency_conversion=>c_on_error-set_to_null
                                  ) AS price,
*               currency_code                         " Übung 12
                @currency AS currency_code
         WHERE carrier_id    = @i_carrier_id
           AND connection_id = @i_connection_id
           AND flight_date   = @i_flight_date
          INTO CORRESPONDING FIELDS OF @flight_raw.

    ENDTRY.

    IF flight_raw IS NOT INITIAL.
      me->carrier_id    = i_carrier_id.
      me->connection_id = i_connection_id.
      me->flight_date   = i_flight_date.

      planetype = flight_raw-plane_type_id.
      seats_max = flight_raw-seats_max.
      seats_occ = flight_raw-seats_occupied.
*      seats_free = flight_raw-seats_max - flight_raw-seats_occupied.
      seats_free = flight_raw-seats_free.    " Übung 11
      price      = flight_raw-price.         " Übung 12 WICHTIG sonst NULL

* convert currencies
*      TRY.                    " Übung 12
*          cl_exchange_rates=>convert_to_local_currency(
*            EXPORTING
*              date              = me->flight_date
*              foreign_amount    = flight_raw-price
*              foreign_currency  = flight_raw-currency_code
*              local_currency    = me->currency
*            IMPORTING
*              local_amount      = me->price
*          ).
*        CATCH cx_exchange_rates.
*          price = flight_raw-price.
*      ENDTRY.

* Set connection details
*      SELECT SINGLE
*        FROM /dmo/connection
*      FIELDS airport_from_id, airport_to_id, departure_time, arrival_time
*       WHERE carrier_id    = @carrier_id
*         AND connection_id = @connection_id
*        INTO @connection_details .

      connection_details = CORRESPONDING #( connections_buffer[ carrier_id = i_carrier_id
                                            connection_id = i_connection_id ] ).

*      connection_details-duration = connection_details-arrival_time
*                                  - connection_details-departure_time.

    ENDIF.
  ENDMETHOD.




  METHOD get_free_seats.
    r_result = me->seats_free.
  ENDMETHOD.

  METHOD get_description.
    r_result = super->get_description(  ).     " Übung 19

* Übung 9

*    DATA txt TYPE string.
*
*    txt = 'Flight &carrid& &connid& on &date& from &from& to &to&'(005).
*
*    txt = replace( val = txt sub = '&carrid&' with = carrier_id ).
*    txt = replace( val = txt sub = '&connid&' with = connection_id ).
*    txt = replace( val = txt sub = '&date&' with = |{ flight_date DATE = USER }| ).
*    txt = replace( val = txt sub = '&from&' with = connection_details-airport_from_id ).
*    txt = replace( val = txt sub = '&to&' with = connection_details-airport_to_id ).
*
*    APPEND txt TO r_result.
*
**    APPEND |Flight { carrier_id } { connection_id } on { flight_date DATE = USER } | &&
**           |from { connection_details-airport_from_id } to { connection_details-airport_to_id } |
**           TO r_result.
*    APPEND |{ 'Planetype:'(006) }      { planetype  } | TO r_result.
    APPEND |{ 'Maximum Seats:'(007) }  { seats_max  } | TO r_result.
    APPEND |{ 'Occupied Seats:'(008) } { seats_occ } | TO r_result.
    APPEND |{ 'Free Seats:'(009) }     { seats_free } | TO r_result.
    APPEND |{ 'Ticket Price:'(010) }   { price CURRENCY = currency } { currency } | TO r_result.
    APPEND |{ 'Duration:'(011) }       { connection_details-duration } minutes| TO r_result.      " Übung 7

  ENDMETHOD.

ENDCLASS.

CLASS lcl_cargo_flight DEFINITION INHERITING FROM lcl_flight.  " Übung 19

  PUBLIC SECTION.

*    TYPES: BEGIN OF st_connection_details,                    " Übung 19 kommentieren
*             airport_from_id TYPE /dmo/airport_from_id,
*             airport_to_id   TYPE /dmo/airport_to_id,
*             departure_time  TYPE /dmo/flight_departure_time,
*             arrival_time    TYPE /dmo/flight_departure_time,
*             duration        TYPE i,
*           END OF st_connection_details.

    TYPES
       tt_flights TYPE STANDARD TABLE OF REF TO lcl_cargo_flight WITH DEFAULT KEY.

* FALSCH:
*    DATA carrier_id    TYPE /dmo/connection_id    READ-ONLY.
*    DATA connection_id TYPE /dmo/carrier_id       READ-ONLY.
* RICHTIG:

*    DATA carrier_id    TYPE /dmo/carrier_id       READ-ONLY.    " Übung 19
*    DATA connection_id TYPE /dmo/connection_id    READ-ONLY.    " Übung 19

*    DATA flight_date   TYPE /dmo/flight_date      READ-ONLY.    " Übung 19

    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.

*    METHODS get_connection_details                              " Übung 19
*      RETURNING
*        VALUE(r_result) TYPE st_connection_details.

    METHODS
      get_free_capacity
        RETURNING
          VALUE(r_result) TYPE /lrn/plane_actual_load.

*    METHODS get_description                                     " Übung 19
*      RETURNING
*        VALUE(r_result) TYPE string_table.


    CLASS-METHODS
      get_flights_by_carrier
        IMPORTING
          i_carrier_id    TYPE /dmo/carrier_id
        RETURNING
          VALUE(r_result) TYPE tt_flights.

  PROTECTED SECTION.
   METHODS get_description REDEFINITION.    "Ubung 22

  PRIVATE SECTION.

    TYPES: BEGIN OF st_flights_buffer,
             carrier_id      TYPE /dmo/carrier_id,
             connection_id   TYPE /dmo/connection_id,
             flight_date     TYPE /dmo/flight_date,
             plane_type_id   TYPE /dmo/plane_type_id,
             maximum_load    TYPE /lrn/plane_maximum_load,
             actual_load     TYPE /lrn/plane_actual_load,
             load_unit       TYPE /lrn/plane_weight_unit,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             departure_time  TYPE /dmo/flight_departure_time,
             arrival_time    TYPE /dmo/flight_arrival_time,
           END OF st_flights_buffer.

    TYPES tt_flights_buffer TYPE HASHED TABLE OF st_flights_buffer
                            WITH UNIQUE KEY carrier_id connection_id flight_date.

*    DATA connection_details TYPE st_connection_details.     " Übung 19

*    DATA planetype TYPE /dmo/plane_type_id.                 " Übung 19

    DATA maximum_load TYPE /lrn/plane_maximum_load.
    DATA actual_load TYPE /lrn/plane_actual_load.
    DATA load_unit    TYPE /lrn/plane_weight_unit.

    CLASS-DATA flights_buffer TYPE tt_flights_buffer.

ENDCLASS.

CLASS lcl_cargo_flight IMPLEMENTATION.

  METHOD get_flights_by_carrier.

    SELECT
      FROM /lrn/cargoflight
    FIELDS carrier_id, connection_id, flight_date,
           plane_type_id, maximum_load, actual_load, load_unit,
           airport_from_id, airport_to_id, departure_time, arrival_time
     WHERE carrier_id    = @i_carrier_id
     ORDER BY flight_date ASCENDING             " Übung 13
      INTO CORRESPONDING FIELDS OF TABLE @flights_buffer.

    LOOP AT flights_buffer INTO DATA(flight).
      APPEND NEW lcl_cargo_flight( i_carrier_id    = flight-carrier_id
                                   i_connection_id = flight-connection_id
                                   i_flight_date   = flight-flight_date )
              TO r_result.

    ENDLOOP.
  ENDMETHOD.

  METHOD constructor.
    super->constructor(
              i_carrier_id    = i_carrier_id
              i_connection_id = i_connection_id
              i_flight_date   = i_flight_date ).      " Übung 19

    " Read buffer
    TRY.
        DATA(flight_raw) = flights_buffer[ carrier_id    = i_carrier_id
                                           connection_id = i_connection_id
                                           flight_date   = i_flight_date ].

      CATCH cx_sy_itab_line_not_found.
        " Read from database if data not found in buffer
        SELECT SINGLE
          FROM /lrn/cargoflight
        FIELDS plane_type_id, maximum_load, actual_load, load_unit,
               airport_from_id, airport_to_id, departure_time, arrival_time
         WHERE carrier_id    = @i_carrier_id
           AND connection_id = @i_connection_id
           AND flight_date   = @i_flight_date
          INTO CORRESPONDING FIELDS OF @flight_raw.
    ENDTRY.

*    carrier_id    =  EXACT #( i_carrier_id ).        " aus Übung 6 nr8
*    connection_id =  EXACT #( i_connection_id ).

    carrier_id    =  ( i_carrier_id ).
    connection_id =  ( i_connection_id ).
    flight_date   = i_flight_date.

    planetype = flight_raw-plane_type_id.
    maximum_load = flight_raw-maximum_load.
    actual_load = flight_raw-actual_load.
    load_unit = flight_raw-load_unit.

    connection_details = CORRESPONDING #( flight_raw ).

    connection_details-duration = me->connection_details-arrival_time
                                    - me->connection_details-departure_time.


  ENDMETHOD.
*  METHOD get_connection_details.                  " Übung 19
*    r_result = me->connection_details.
*  ENDMETHOD.


  METHOD get_free_capacity.
    r_result = maximum_load - actual_load.
  ENDMETHOD.

  METHOD get_description.                          " Übung 19

*    APPEND |Flight { carrier_id } { connection_id } on { flight_date DATE = USER } | &&
*           |from { connection_details-airport_from_id } to { connection_details-airport_to_id } |
*           TO r_result.
*    APPEND |Planetype:     { planetype } |                         TO r_result.
    APPEND |Maximum Load:  { maximum_load         } { load_unit }| TO r_result.
    APPEND |Free Capacity: { get_free_capacity( ) } { load_unit }| TO r_result.

  ENDMETHOD.

ENDCLASS.

CLASS lcl_carrier DEFINITION .

  PUBLIC SECTION.

    INTERFACES lif_output.
                                              " Übung 22
    ALIASES: get_output FOR lif_output~get_output,
             tt_output FOR lif_output~tt_output,
             t_output FOR lif_output~t_output.

    CLASS-METHODS get_instance               "Übung 23- Factory method- using quick fix on class
      IMPORTING
        i_carrier_id TYPE /dmo/carrier_id
      RETURNING
        value(r_result) TYPE REF TO lcl_carrier.


    DATA carrier_id TYPE /dmo/carrier_id READ-ONLY.

    METHODS constructor
      IMPORTING
                i_carrier_id TYPE /dmo/carrier_id.
*      RAISING   cx_abap_invalid_value
*                cx_abap_auth_check_exception.    "Factory method



    METHODS find_passenger_flight
      IMPORTING
        i_airport_from_id TYPE /dmo/airport_from_id
        i_airport_to_id   TYPE /dmo/airport_to_id
        i_from_date       TYPE /dmo/flight_date
        i_seats           TYPE i
      EXPORTING
        e_flight          TYPE REF TO lcl_flight                 " Übung 20
        e_days_later      TYPE i.

    METHODS find_cargo_flight
      IMPORTING
        i_airport_from_id TYPE /dmo/airport_from_id
        i_airport_to_id   TYPE /dmo/airport_to_id
        i_from_date       TYPE /dmo/flight_date
        i_cargo           TYPE /lrn/plane_actual_load
      EXPORTING
        e_flight          TYPE REF TO lcl_flight                 " Übung 20
        e_days_later      TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA name          TYPE /dmo/carrier_name .
    DATA currency_code TYPE /dmo/currency_code ##NEEDED.

    DATA passenger_flights TYPE lcl_passenger_flight=>tt_flights.
    DATA cargo_flights TYPE lcl_cargo_flight=>tt_flights.

    DATA flights       TYPE lcl_flight=>tab.

    METHODS get_average_free_seats
      RETURNING VALUE(r_result) TYPE i.

    DATA pf_count TYPE i.                  " Übung 20
    DATA cf_count TYPE i.                  " Übung 20

ENDCLASS.

CLASS lcl_carrier IMPLEMENTATION.

  METHOD get_instance.                   "ADded as per Factory method create

   SELECT SINGLE
      FROM /lrn/carrier
      FIELDS concat_with_space( carrier_id, name, 1 ) AS name, currency_code
      WHERE carrier_id = @i_carrier_id
*      INTO ( @me->name, @me->currency_code ).
        INTO @DATA(details).

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE cx_abap_invalid_value.

    ENDIF.

    AUTHORITY-CHECK
      OBJECT '/LRN/CARR'
      ID '/LRN/CARR' FIELD i_carrier_id
      ID 'ACTVT'     FIELD '03'.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE cx_abap_auth_check_exception.
      ENDIF.

    r_result = NEW #( i_carrier_id = i_carrier_id ).

   r_result->name          = details-name.
  r_result->currency_code = details-currency_code.   " Added these 2 as part of factory method

  ENDMETHOD.

  METHOD constructor.

    me->carrier_id = i_carrier_id.

*    SELECT SINGLE                               " Übung 18 alles Kommentieren
*      FROM /lrn/carrier
**    FIELDS name, currency_code                 " Übung 11
*      FIELDS concat_with_space( carrier_id, name, 1 ), currency_code
*     WHERE carrier_id = @i_carrier_id
*     INTO ( @me->name, @me->currency_code ).

*    SELECT SINGLE                                " Übung 18 neue Select Anweisung
*       FROM /lrn/i_carrier
*      FIELDS concat_with_space( airlineid, name, 1 ), currencycode
*     WHERE airlineid = @i_carrier_id
*      INTO (  @me->name, @me->currency_code ).

*    SELECT SINGLE                               " Übung 18 wieder neu
*      FROM /lrn/carrier
*      FIELDS concat_with_space( carrier_id, name, 1 ), currency_code
*     WHERE carrier_id = @i_carrier_id
*     INTO ( @me->name, @me->currency_code ).
*
*
*    IF sy-subrc <> 0.
*      RAISE EXCEPTION TYPE cx_abap_invalid_value.
*    ENDIF.
*
*    AUTHORITY-CHECK OBJECT 'LRN/CARR'     " Übung 18
*       ID '/LRN/CARR' FIELD i_carrier_id
*       ID 'ACTVT' FIELD '03'.
*
*    IF sy-subrc <> 0.
*
*      RAISE EXCEPTION TYPE cx_abap_auth_check_exception.
*
*    ENDIF.

*    name = carrier_id && ` ` && name.

    DATA(passenger_flights) =                                     " Übung 20
        lcl_passenger_flight=>get_flights_by_carrier(
              i_carrier_id    = i_carrier_id ).
    pf_count = lines(  passenger_flights ).                       " Übung 20

    DATA(cargo_flights) =
        lcl_cargo_flight=>get_flights_by_carrier(
              i_carrier_id    = i_carrier_id ).
    cf_count = lines( cargo_flights   ).                          " Übung 20

*Version 1
    LOOP AT passenger_flights INTO DATA(passflight).              " Übung 20
      APPEND passflight TO flights.   "UpCast
    ENDLOOP.


    LOOP AT cargo_flights INTO DATA(cargoflight).                 " Übung 20
      APPEND cargoflight TO flights.   "UpCast
    ENDLOOP.

*Version 2
*    me->flights = CORRESPONDING #( base ( passenger_flights )  cargo_flights  ).


**Version 3
*    me->flights = CORRESPONDING #( base ( me->flights )  cargo_flights  ).
*    me->flights = CORRESPONDING #( base ( me->flights )  passenger_flights ).

  ENDMETHOD.

* Übung 8

  METHOD lif_output~get_output.

    APPEND |{ 'Carrier Name:'(001) } { me->name }                         | TO r_result. " Übung 20
    APPEND |{ 'Passenger Flights:'(002) }  { pf_count }                   | TO r_result.
    APPEND |{ 'Average free seats:'(003) } { get_average_free_seats(  ) } | TO r_result.
    APPEND |{ 'Cargo Flights:'(004) }      { cf_count }                   | TO r_result. " Übung 20

  ENDMETHOD.

  METHOD find_cargo_flight.

    e_days_later = 99999999.

*    LOOP AT me->cargo_flights INTO DATA(flight)
    LOOP AT me->flights INTO DATA(flight)                                        " Übung 20
      WHERE table_line->flight_date >= i_from_date
       AND table_line IS INSTANCE OF lcl_cargo_flight.                           " Übung 20

      DATA(connection_details) = flight->get_connection_details(  ).

      IF connection_details-airport_from_id = i_airport_from_id
       AND connection_details-airport_to_id = i_airport_to_id
*       AND flight->get_free_capacity(  ) >= i_cargo.                              " Übung 20
        AND CAST lcl_cargo_flight( flight )->get_free_capacity( )  >= i_cargo.     " Übung 20
*        DATA(days_later) =  i_from_date - flight->flight_date. " Hier mit Fehler
        DATA(days_later) =  flight->flight_date - i_from_date. " Hier ohne Fehler

        IF days_later < e_days_later. "earlier than previous one?
          e_flight = flight.
          e_days_later = days_later.
        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD find_passenger_flight.

    e_days_later = 99999999.

    LOOP AT me->passenger_flights INTO DATA(flight)
         WHERE table_line->flight_date >= i_from_date
          AND table_line IS INSTANCE OF lcl_passenger_flight.                         " Übung 20

      DATA(connection_details) = flight->get_connection_details(  ).

      IF connection_details-airport_from_id = i_airport_from_id
       AND connection_details-airport_to_id = i_airport_to_id
*       AND flight->get_free_seats( ) >= i_seats.
        AND CAST lcl_passenger_flight( flight )->get_free_seats( ) >= i_seats.         " Übung 20


        DATA(days_later) = flight->flight_date - i_from_date.

        IF days_later < e_days_later. "earlier than previous one?
          e_flight = flight.
          e_days_later = days_later.
        ENDIF.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD get_average_free_seats.

*    DATA total TYPE i.

*    LOOP AT passenger_flights INTO DATA(flight).  "  Übung 13
*
*      total = total + flight->get_free_seats( ).
*
*    ENDLOOP.
*
*    r_result = total / lines( passenger_flights ).

*    SELECT FROM /lrn/passflight                    " Übung 13  " Übung 14 später aufgabe 4 Kommentieren
*    FIELDS SUM( seats_max - seats_occupied ) AS sum,
*    COUNT(*) AS count
*    WHERE carrier_id = @carrier_id
*    INTO @DATA(aggregates).
*
*    r_result = aggregates-sum / aggregates-count.

*    r_result = REDUCE #(                                     " Übung 20
*                 INIT i = 0
*                  FOR flight IN passenger_flights
*                  NEXT i = i + flight->get_free_seats( )
*                      )
*                    / lines( passenger_flights ).

    r_result = REDUCE #(                                      " Übung 20
                INIT i = 0
                   FOR <flight> IN flights
               WHERE ( table_line IS INSTANCE OF lcl_passenger_flight )
                 NEXT i += CAST lcl_passenger_flight( <flight> )->get_free_seats( )
               ) / pf_count .


  ENDMETHOD.

ENDCLASS.

