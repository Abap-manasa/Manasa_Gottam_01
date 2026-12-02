*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_connection definition create private.  " wichtig create Private
                                             "kein New # auserhalb der klasse

  public section.
    METHODS constructor
      IMPORTING
        airlineid TYPE /dmo/carrier_id
        connectionnumber TYPE /dmo/connection_id
        fromairport TYPE /dmo/airport_from_id
        toairport TYPE /dmo/airport_to_id.

   METHODS get_attributes RETURNING VALUE(rt_result) TYPE string_table.

   CLASS-METHODS get_connection                                 "statische factory method
                 IMPORTING
                 airlineid TYPE /dmo/carrier_id
                 connectionnumber TYPE /dmo/connection_id

    RETURNING VALUE(ro_connection) TYPE REF TO lcl_connection.

   class-METHODS get_n_o_connections RETURNING VALUE(rv_count) TYPE i.

   CLASS-DATA gv_n_o_connections TYPE i.


  protected section.
  private section.

  DATA: airlineid TYPE /dmo/carrier_id,
        connectionnumber TYPE /dmo/connection_id,
        fromAirport TYPE /dmo/airport_from_id,
        toairport TYPE /dmo/airport_to_id.

 TYPES: BEGIN OF ts_instance,                              " Das kommt beim Singleton Pattern hinzu
          airlineid TYPE /dmo/carrier_id,
          connectionnumber TYPE /dmo/connection_id,
          object   TYPE REF TO lcl_connection,
          END OF ts_instance.

 TYPES tt_instance TYPE HASHED TABLE OF ts_instance
            WITH UNIQUE KEY airlineid connectionnumber.

  CLASS-DATA connections TYPE tt_instance.

endclass.

class lcl_connection implementation.

  method constructor.

    me->airlineid = airlineid.
    me->connectionnumber = connectionnumber.
    me->fromairport = fromairport.
    me->toairport = toairport.

    gv_n_o_connections = gv_n_o_connections + 1.

  endmethod.


 method get_connection.

 DATA: fromAirport TYPE /dmo/airport_from_id,
        toairport TYPE /dmo/airport_to_id.


  IF NOT line_exists( connections[ airlineid = airlineid connectionnumber = connectionnumber ] ). " Abfrage Singleton

 SELECT SINGLE FROM /dmo/connection
             FIELDS airport_from_id,airport_to_id
             where carrier_id = @airlineid
             and connection_id = @connectionnumber
             INTO ( @fromairport, @toairport ).

             ro_connection = NEW #( airlineid = airlineid
                                    connectionnumber = connectionnumber
                                    fromairport = fromairport
                                    toairport = toairport ).

            DATA(newinstance) = VALUE ts_instance( airlineid = airlineid
                                                  connectionnumber = connectionnumber
                                                    object = ro_connection ).

             INSERT newinstance INTO TABLE connections.

     ELSE.
     ro_connection = connections[ airlineid = airlineid
                               connectionnumber = connectionnumber ]-object.

ENDIF.
  endmethod.

   method get_n_o_connections.

   rv_count = gv_n_o_connections.

  endmethod.

  method get_attributes.

  APPEND |Fluggesellschaft: { me->airlineid } | TO rt_result.
  APPEND |Carrid: { me->connectionnumber } | to rt_result.
      APPEND |Abflughafen: { me->fromairport } | to rt_result.
      APPEND |Zielflughafen: { me->toairport } | to rt_result.
      APPEND |-----------------------------------------| to rt_result.

  endmethod.





endclass.
