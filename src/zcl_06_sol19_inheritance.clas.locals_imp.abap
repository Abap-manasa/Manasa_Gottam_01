*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_flight definition ABSTRACT. "added for parent class

  public section.

  DATA carrier_id    TYPE /dmo/carrier_id       READ-ONLY.
    DATA connection_id TYPE /dmo/connection_id    READ-ONLY.
    DATA flight_date   TYPE /dmo/flight_date      READ-ONLY.

  METHODS constructor
  IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.


  TYPES:
      BEGIN OF st_connection_details,
        airport_from_id TYPE /dmo/airport_from_id,
        airport_to_id   TYPE /dmo/airport_to_id,
        departure_time  TYPE /dmo/flight_departure_time,
        arrival_time    TYPE /dmo/flight_departure_time,

         duration TYPE i, "as part of übung 7


      END OF st_connection_details.

       METHODS get_description RETURNING VALUE(r_result) TYPE string_table.

         METHODS: get_connection_details
      RETURNING
        VALUE(r_result) TYPE st_connection_details.



  protected section.

  DATA planetype TYPE /dmo/plane_type_id.
  DATA connection_details TYPE st_connection_details.


  private section.

endclass.

class lcl_flight implementation.

 METHOD constructor.
             me->carrier_id = i_carrier_id.
             me->connection_id = i_connection_id.
             me->flight_date = i_flight_date.
 ENDMETHOD.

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



endclass.



CLASS lcl_passenger_flight DEFINITION INHERITING FROM lcl_flight.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.

*

    TYPES
      tt_flights TYPE STANDARD TABLE OF REF TO lcl_passenger_flight WITH DEFAULT KEY.

*    METHODS: get_connection_details
*      RETURNING
*        VALUE(r_result) TYPE st_connection_details.

    METHODS
      get_free_seats
        RETURNING
          VALUE(r_result) TYPE i.

*    METHODS
*      get_description RETURNING VALUE(r_result) TYPE string_table.
 METHODS get_description REDEFINITION.

    CLASS-METHODS class_constructor.
    CLASS-METHODS
      get_flights_by_carrier
        IMPORTING
          i_carrier_id    TYPE /dmo/carrier_id
        RETURNING
          VALUE(r_result) TYPE tt_flights.

  PROTECTED SECTION.
  PRIVATE SECTION.

*    DATA planetype TYPE /dmo/plane_type_id.

    DATA seats_max  TYPE /dmo/plane_seats_max.
    DATA seats_occ  TYPE /dmo/plane_seats_occupied.
    DATA seats_free TYPE i.

    DATA price TYPE /dmo/flight_price.
    CLASS-DATA currency TYPE /dmo/currency_code VALUE 'EUR'.

    TYPES: BEGIN OF st_flights_buffer,
             carrier_id     TYPE /lrn/passflight-carrier_id,
             connection_id  TYPE /lrn/passflight-connection_id,
             flight_date    TYPE /lrn/passflight-flight_date,
             plane_type_id  TYPE /lrn/passflight-plane_type_id,
             seats_max      TYPE /lrn/passflight-seats_max,
             seats_occupied TYPE /lrn/passflight-seats_occupied,
*             *     Aspart of Übung 11
             seats_free     TYPE i,
             price          TYPE /lrn/passflight-price,
             currency_code  TYPE /lrn/passflight-currency_code,

           END OF st_flights_buffer.

*    CLASS-DATA: flights_buffer TYPE TABLE OF st_flights_buffer.

* As part of Übung -16 starts

*CLASS-DATA: flights_buffer
*                TYPE SORTED TABLE OF st_flights_buffer
*                WITH NON-UNIQUE KEY carrier_id connection_id    " As part of Übung 17
*                flight_date.

*  16- Ends

 CLASS-DATA: flights_buffer
                TYPE HASHED TABLE OF st_flights_buffer
                WITH UNIQUE KEY carrier_id connection_id flight_date   "Übung-17
                 WITH NON-UNIQUE SORTED KEY sk_carrier COMPONENTS
                 carrier_id.

*    DATA connection_details TYPE st_connection_details.

    TYPES:
      BEGIN OF st_connections_buffer,
        carrier_id      TYPE /dmo/carrier_id,
        connection_id   TYPE /dmo/connection_id,
        airport_from_id TYPE /dmo/airport_from_id,
        airport_to_id   TYPE /dmo/airport_to_id,
        departure_time  TYPE /dmo/flight_departure_time,
        arrival_time    TYPE /dmo/flight_departure_time,

        timzone_from TYPE timezone,
      timzone_to TYPE timezone,    " As part of Übung 10

        duration TYPE i, "as part of übung 7

      END OF st_connections_buffer.


* As part of Übung 16- starts using Hash table

*    CLASS-DATA connections_buffer TYPE TABLE OF st_connections_buffer.
CLASS-DATA connections_buffer
               TYPE HASHED TABLE OF st_connections_buffer
               WITH UNIQUE KEY carrier_id connection_id.

ENDCLASS.

CLASS lcl_passenger_flight IMPLEMENTATION.

  METHOD class_constructor.

*    SELECT
*      FROM /lrn/airport                "as part of Übung 7  time zones available in DATAbase lrn/Airport table
*      FIELDS airport_id, timzone
*      INTO TABLE @DATA(airports).


* as part of übung 10-starts

DATA(today) = cl_abap_context_info=>get_system_date( ).   "as part of übung 12 & 7
    SELECT
      FROM ( ( /lrn/connection as c
       LEFT OUTER JOIN /lrn/airport AS f
       ON c~airport_from_id = f~airport_id )

     LEFT OUTER JOIN /lrn/airport AS t
       ON c~airport_to_id = t~airport_id )

    FIELDS carrier_id, connection_id,
           airport_from_id, airport_to_id, departure_time, arrival_time,

        f~timzone AS timzone_from,
          t~timzone AS timzone_to,


          "sql func- calculates diff between 2 specified time stamp
             div(
             tstmp_seconds_between(
               tstmp1 = dats_tims_to_tstmp(
                          date  = @today,
                          time  = c~departure_time,
                          tzone = f~timzone ),
               tstmp2 = dats_tims_to_tstmp(
                          date  = @today,
                          time  = c~arrival_time,
                          tzone = t~timzone )
                                  ),
             60 )  AS duration                         " As part of übung 12- dividing by 60 for result in mins
*
      INTO TABLE @connections_buffer.

*      as part of übung 10-ENDs

* Übung 7 änderungen

*DATA(today) = cl_abap_context_info=>get_system_date(  ).

*LOOP AT connections_buffer INTO DATA(connection).
*
*CONVERT DATE today
*        TIME connection-departure_time
**        TIME ZONE airports[ airport_id = connection-airport_from_id ]-timzone
**        aspart of Übung 10- removing from airports db table selecting from internal for timezone
*         TIME ZONE connection-timzone_from
*        INTO UTCLONG DATA(departure_utclong).
*
*CONVERT DATE today
*        TIME connection-arrival_time
**        TIME ZONE airports[ airport_id = connection-airport_to_id ]-timzone
*        TIME ZONE connection-timzone_to
*        INTO UTCLONG DATA(arrival_utclong).
*
*connection-duration = utclong_diff( high = arrival_utclong
*                                low = departure_utclong ) / 60.
*
*  MODIFY connections_buffer FROM connection TRANSPORTING duration.
*
*     ENDLOOP.
"Ende änderungen Übung 7

  ENDMETHOD.

  METHOD get_flights_by_carrier.

*    SELECT
*      FROM /lrn/passflight
*    FIELDS carrier_id, connection_id, flight_date
*     WHERE carrier_id    = @i_carrier_id
*      INTO TABLE @DATA(keys).

"Übung 14 - starts

 IF NOT line_exists( flights_buffer[  KEY sk_carrier
                          COMPONENTS carrier_id = i_carrier_id  ] ).
    SELECT
      FROM /lrn/passflight
    FIELDS carrier_id, connection_id, flight_date,
           plane_type_id, seats_max, seats_occupied,
           seats_max - seats_occupied AS seats_free,  " As part of übung 11
*           price, currency_code
            currency_conversion(
             amount             = price,
             source_currency    = currency_code,
             target_currency    = @currency,
             exchange_rate_date = flight_date,
             on_error           =
               @sql_currency_conversion=>c_on_error-set_to_null
                              ) AS price,
           @currency AS currency_code                        "As part of Übung 12

     WHERE carrier_id = @i_carrier_id

*     ORDER BY flight_date ASCENDING   " Übung 13- wrote Übung - 14commentedas part of sorted based on date
*      INTO TABLE @flights_buffer.



 APPENDING TABLE @flights_buffer .

*  SORT flights_buffer BY carrier_id connection_id flight_date.  " commented Übung-16

*  DELETE ADJACENT DUPLICATES FROM flights_buffer
*    COMPARING carrier_id connection_id flight_date.

ENDIF.


*    LOOP AT flights_buffer INTO DATA(flight) where carrier_id = i_carrier_id.  "Übung 14
*      APPEND NEW lcl_passenger_flight( i_carrier_id    = flight-carrier_id
*                                       i_connection_id = flight-connection_id
*                                       i_flight_date   = flight-flight_date )
*              TO r_result.
*    ENDLOOP.


* r_result = VALUE #( FOR flight IN flights_buffer
*               WHERE ( carrier_id = i_carrier_id )      "As part of Übung 15
*               (
*                 NEW lcl_passenger_flight(
*                       i_carrier_id    = flight-carrier_id
*                       i_connection_id = flight-connection_id
*                       i_flight_date   = flight-flight_date )
*               )
*           ).
"Übung 14 - ENDS

*Übung - 15 starts
 r_result = VALUE #(
               FOR <flight> IN flights_buffer   " with Field symbols - we have assign in angular brackets<obj>
                USING KEY sk_carrier           " Übung 17 Secondary sorted key
                 WHERE ( carrier_id = i_carrier_id ) (
                   NEW lcl_passenger_flight(
                         i_carrier_id    = <flight>-carrier_id
                         i_connection_id = <flight>-connection_id
                         i_flight_date   = <flight>-flight_date )
                                                     )
             ).

*Übung 15 Ends

  ENDMETHOD.


  METHOD constructor.

  super->constructor(  i_carrier_id = i_carrier_id
             i_connection_id = i_connection_id
             i_flight_date = i_flight_date ).

    TRY.
        DATA(flight_raw) = flights_buffer[ carrier_id = i_carrier_id
                                          connection_id = i_connection_id
                                          flight_date = i_flight_date ].

      CATCH cx_sy_itab_line_not_found.

        SELECT SINGLE
          FROM /lrn/passflight
        FIELDS plane_type_id, seats_max, seats_occupied,
         seats_max - seats_occupied AS seats_free,
*         price,
           currency_conversion(
             amount             = price,   "übung -12
             source_currency    = currency_code,
             target_currency    = @currency,
             exchange_rate_date = flight_date,
             on_error           =
               @sql_currency_conversion=>c_on_error-set_to_null
                              ) AS price,
*           currency_code
           @currency AS currency_code   "übung -12
         WHERE carrier_id    = @i_carrier_id
           AND connection_id = @i_connection_id
           AND flight_date   = @i_flight_date
          INTO CORRESPONDING FIELDS OF @flight_raw .
    ENDTRY.

    IF sy-subrc = 0.
      me->carrier_id    = i_carrier_id.
      me->connection_id = i_connection_id.
      me->flight_date   = i_flight_date.

      planetype = flight_raw-plane_type_id.
      seats_max = flight_raw-seats_max.
      seats_occ = flight_raw-seats_occupied.
*      seats_free = flight_raw-seats_max - flight_raw-seats_occupied.
seats_free = flight_raw-seats_free.   "as part of übung 11

* As part of übung 12 starts

* convert currencies
*      TRY.
*          cl_exchange_rates=>convert_to_local_currency(
*            EXPORTING
*              date              = me->flight_date
*              foreign_amount    = flight_raw-price
*              foreign_currency  = flight_raw-currency_code
*              local_currency    = currency
*            IMPORTING
*              local_amount      = me->price
*          ).
*        CATCH cx_exchange_rates.
*          CLEAR price.
*      ENDTRY.

 price = flight_raw-price.
*  As part of übung 12 Ends
* Set connection details
*      SELECT SINGLE
*        FROM /lrn/connection
*      FIELDS airport_from_id, airport_to_id, departure_time, arrival_time
*       WHERE carrier_id    = @carrier_id
*         AND connection_id = @connection_id
*        INTO @connection_details .

      connection_details = CORRESPONDING #( connections_buffer[
                                                 carrier_id    = i_carrier_id
                                                 connection_id = i_connection_id ]
                                           ).

    ENDIF.
  ENDMETHOD.

*  METHOD get_connection_details.
*    r_result = me->connection_details.
*  ENDMETHOD.


  METHOD get_free_seats.
    r_result = me->seats_free.
  ENDMETHOD.

METHOD get_description.
         r_result = super->get_description(  ).     " Übung 19
                 " Übung 19- shift to ober klasse

* As part of übung 9- start

*    APPEND |Flight { carrier_id } { connection_id } on { flight_date DATE = USER } | &&
*           |from { connection_details-airport_from_id } to { connection_details-airport_to_id } |
*           TO r_result.
*DATA txt TYPE string.
* txt = 'Flight &carrid& &connid& on &date& from &from& to &to&'(005). "link the literal text 005
* txt = replace( val = txt sub = '&carrid&' with = carrier_id ).
* txt = replace( val = txt sub = '&connid&' with = connection_id ).
*  txt = replace( val = txt sub = '&date&'   with = |{ flight_date DATE = USER }| ).
*  txt = replace( val = txt sub = '&from&'   with = connection_details-airport_from_id ).
*  txt = replace( val = txt sub = '&to&'     with = connection_details-airport_to_id ).
* APPEND txt TO r_result.
*
*  APPEND |{ 'Planetype:'(006)      } { planetype  }| TO r_result.
    APPEND |{ 'Maximum Seats:'(007)  } { seats_max  }| TO r_result.
    APPEND |{ 'Occupied Seats:'(008) } { seats_occ  }| TO r_result.
    APPEND |{ 'Free Seats:'(009)     } { seats_free }| TO r_result.
    APPEND |{ 'Ticket Price:'(010)   } { price CURRENCY = currency } { currency }| TO r_result.
    APPEND |{ 'Duration:'(011)       } { connection_details-duration } { 'minutes'(012) }| TO r_result.


*    APPEND |Planetype:      { planetype  } | TO r_result.
*    APPEND |Maximum Seats:  { seats_max  } | TO r_result.
*    APPEND |Occupied Seats: { seats_occ  } | TO r_result.
*    APPEND |Free Seats:     { seats_free } | TO r_result.
*    APPEND |Ticket Price:   { price CURRENCY = currency } { currency } | TO r_result.
*
*    APPEND |Duration:       { connection_details-duration } minutes| TO r_result.  " as part of übung 7

*  As part of übung 9- ENDs

  ENDMETHOD.

ENDCLASS.

CLASS lcl_cargo_flight DEFINITION INHERITING FROM lcl_flight.

  PUBLIC SECTION.

*    TYPES: BEGIN OF st_connection_details,
*             airport_from_id TYPE /dmo/airport_from_id,
*             airport_to_id   TYPE /dmo/airport_to_id,
*             departure_time  TYPE /dmo/flight_departure_time,
*             arrival_time    TYPE /dmo/flight_departure_time,
*             duration        TYPE i,
*           END OF st_connection_details.

    TYPES
       tt_flights TYPE STANDARD TABLE OF REF TO lcl_cargo_flight WITH DEFAULT KEY.

* wrong:
*    DATA carrier_id    TYPE /dmo/connection_id    READ-ONLY.
*    DATA connection_id TYPE /dmo/carrier_id       READ-ONLY.
* correct:
*    DATA carrier_id    TYPE /dmo/carrier_id       READ-ONLY.
*    DATA connection_id TYPE /dmo/connection_id    READ-ONLY.
*
*    DATA flight_date   TYPE /dmo/flight_date      READ-ONLY.

    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.

*  METHODS get_connection_details
*      RETURNING
*        VALUE(r_result) TYPE st_connection_details.

    METHODS
      get_free_capacity
        RETURNING
          VALUE(r_result) TYPE /lrn/plane_actual_load.

 METHODS get_description REDEFINITION.
*      RETURNING
*        VALUE(r_result) TYPE string_table.

    CLASS-METHODS
      get_flights_by_carrier
        IMPORTING
          i_carrier_id    TYPE /dmo/carrier_id
        RETURNING
          VALUE(r_result) TYPE tt_flights.

  PROTECTED SECTION.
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

*    DATA connection_details TYPE st_connection_details.

*    DATA planetype TYPE /dmo/plane_type_id.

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

     ORDER BY flight_date ASCENDING          "Übung 13
      INTO CORRESPONDING FIELDS OF TABLE @flights_buffer.

    LOOP AT flights_buffer INTO DATA(flight).
      APPEND NEW lcl_cargo_flight( i_carrier_id    = flight-carrier_id
                                   i_connection_id = flight-connection_id
                                   i_flight_date   = flight-flight_date )
              TO r_result.

    ENDLOOP.
  ENDMETHOD.

  METHOD constructor.

super->constructor(  i_carrier_id = i_carrier_id
             i_connection_id = i_connection_id
             i_flight_date = i_flight_date ).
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

*    carrier_id    =  EXACT #( i_carrier_id ).
    carrier_id    =  i_carrier_id .
*    connection_id =  EXACT #( i_connection_id ).
    connection_id =  i_connection_id .
    flight_date   = i_flight_date.

    planetype = flight_raw-plane_type_id.
    maximum_load = flight_raw-maximum_load.
    actual_load = flight_raw-actual_load.
    load_unit = flight_raw-load_unit.

    connection_details = CORRESPONDING #( flight_raw ).

    connection_details-duration = ( connection_details-arrival_time
                                  - connection_details-departure_time )
                                  / 60.

  ENDMETHOD.


*  METHOD get_connection_details.
*    r_result = me->connection_details.
*  ENDMETHOD.


  METHOD get_free_capacity.
    r_result = maximum_load - actual_load.
  ENDMETHOD.

  METHOD get_description.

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

*    TYPES t_output TYPE c LENGTH 40.
    TYPES t_output TYPE string.

    TYPES tt_output TYPE STANDARD TABLE OF t_output
                    WITH NON-UNIQUE DEFAULT KEY.

    DATA carrier_id TYPE /dmo/carrier_id READ-ONLY.

    METHODS constructor
      IMPORTING
                i_carrier_id TYPE /dmo/carrier_id
      RAISING   cx_abap_invalid_value
                cx_abap_auth_check_exception.

    METHODS get_output RETURNING VALUE(r_result) TYPE tt_output.

    METHODS find_passenger_flight
      IMPORTING
        i_airport_from_id TYPE /dmo/airport_from_id
        i_airport_to_id   TYPE /dmo/airport_to_id
        i_from_date       TYPE /dmo/flight_date
        i_seats           TYPE i
      EXPORTING
        e_flight          TYPE REF TO lcl_passenger_flight
        e_days_later      TYPE i.

    METHODS find_cargo_flight
      IMPORTING
        i_airport_from_id TYPE /dmo/airport_from_id
        i_airport_to_id   TYPE /dmo/airport_to_id
        i_from_date       TYPE /dmo/flight_date
        i_cargo           TYPE /lrn/plane_actual_load
      EXPORTING
        e_flight          TYPE REF TO lcl_cargo_flight
        e_days_later      TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA name          TYPE string.
    DATA currency_code TYPE /dmo/currency_code ##NEEDED.

    DATA passenger_flights TYPE lcl_passenger_flight=>tt_flights.

    DATA cargo_flights TYPE lcl_cargo_flight=>tt_flights.

    METHODS get_average_free_seats
      RETURNING VALUE(r_result) TYPE i.

ENDCLASS.

CLASS lcl_carrier IMPLEMENTATION.

  METHOD constructor.

    me->carrier_id = i_carrier_id.


* Authorization check for valid flights

    SELECT SINGLE
      FROM /lrn/carrier
*    FIELDS name, currency_code
   FIELDS concat_with_space( carrier_id, name, 1 ), currency_code   "as part of übung 11

     WHERE carrier_id = @i_carrier_id
     INTO ( @me->name, @me->currency_code ).

* As part of Übung 18 commented- starts new code
* SELECT SINGLE
*    FROM /LRN/I_Carrier
*    FIELDS concat_with_space( AirlineID, Name, 1 ), CurrencyCode  " here AirlineID is the ID in I_Carrier
*    WHERE AirlineID = @i_carrier_id
*    INTO ( @me->name, @me->currency_code ).
* ENDS-Übung 18

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

* raise exception when it is invalid
 AUTHORITY-CHECK
    OBJECT '/LRN/CARR'
      ID '/LRN/CARR' FIELD i_carrier_id
      ID 'ACTVT'     FIELD '03'.
  IF sy-subrc <> 0.
    RAISE EXCEPTION TYPE cx_abap_auth_check_exception.
  ENDIF.

*    name = carrier_id && ` ` && name.   "as part of übung 11

    passenger_flights =
        lcl_passenger_flight=>get_flights_by_carrier(
              i_carrier_id    = i_carrier_id ).

    cargo_flights =
        lcl_cargo_flight=>get_flights_by_carrier(
              i_carrier_id    = i_carrier_id ).

  ENDMETHOD.

  METHOD get_output.
*  As part of Übung 8 text literls we gave no#s and text - start
    APPEND |{ 'Carrier Name:'(001) }     { me->name } | TO r_result.
    APPEND |{ 'Passenger Flights:'(002) }  { lines( passenger_flights ) } | TO r_result.
    APPEND |{ 'Average free seats:'(003) } { get_average_free_seats(  ) } | TO r_result.
    APPEND |{ 'Cargo Flights:'(004) }      { lines( cargo_flights     ) } | TO r_result.
*  As part of Übung 8 text literls we gave no#s and text - END
  ENDMETHOD.

  METHOD find_cargo_flight.

    e_days_later = 99999999.

    LOOP AT me->cargo_flights INTO DATA(flight)
        WHERE table_line->flight_date >= i_from_date.

      DATA(connection_details) = flight->get_connection_details(  ).

      IF connection_details-airport_from_id = i_airport_from_id
       AND connection_details-airport_to_id = i_airport_to_id
       AND flight->get_free_capacity(  ) >= i_cargo.

*        DATA(days_later) =  i_from_date - flight->flight_date.
        DATA(days_later) =   flight->flight_date - i_from_date .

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
         WHERE table_line->flight_date >= i_from_date.

      DATA(connection_details) = flight->get_connection_details(  ).

      IF connection_details-airport_from_id = i_airport_from_id
       AND connection_details-airport_to_id = i_airport_to_id
       AND flight->get_free_seats( ) >= i_seats.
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
*
*    LOOP AT passenger_flights INTO DATA(flight).
*
*      total = total + flight->get_free_seats( ).
*
*    ENDLOOP.
*
*    r_result = total / lines( passenger_flights ).


* As part Übung 14 - starts

*SELECT FROM /lrn/passflight
*FIELDS SUM( seats_max - seats_occupied ) AS sum,
* COUNT(*) AS count
*    WHERE carrier_id = @carrier_id
*    INTO @DATA(aggregates).
*
*    r_result = aggregates-sum / aggregates-count.   " Übung 13

r_result = REDUCE #(
               INIT i = 0
               FOR flight IN passenger_flights
               NEXT i = i + flight->get_free_seats( )
             )
             / lines( passenger_flights ).

* As part Übung 14 - ends

*optional code for Übung 13
*SELECT FROM /lrn/passflight
*    FIELDS CAST( AVG( seats_max - seats_occupied )
*AS INT4 )
*    WHERE carrier_id = @carrier_id
*    INTO @r_result.

 ENDMETHOD.

ENDCLASS.
