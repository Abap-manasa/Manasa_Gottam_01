*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcx_no_connection definition INHERITING FROM cx_static_check.

PUBLIC SECTION.

INTERFACES if_t100_message.

*METHODS constructor
constants:                  "strg+ space bar for creating exception class
*  begin of ZCL_06_28_AUSNAHME_KLASSE,
    begin of lcx_no_connection,
    msgid type symsgid value 'msgid',
    msgno type symsgno value 'msgno',
    attr1 type scx_attrname value 'attr1',
    attr2 type scx_attrname value 'attr2',
    attr3 type scx_attrname value 'attr3',
    attr4 type scx_attrname value 'attr4',
  end of lcx_no_connection.

DATA airlineid TYPE /dmo/carrier_id READ-ONLY.
DATA connectionnumber TYPE /dmo/connection_id READ-ONLY.

ENDCLASS.

class lcx_no_connection implementation.


ENDCLASS.
