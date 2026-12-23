CLASS lhc_zr_cs01_statistic001 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR statistic
        RESULT result,

      deactivateOthers FOR DETERMINE ON SAVE
        IMPORTING keys FOR statistic~deactivateOthers.
ENDCLASS.

CLASS lhc_zr_cs01_statistic001 IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD deactivateOthers.
    READ ENTITIES OF zr_cs01_statistic001 IN LOCAL MODE
      ENTITY statistic
        FIELDS ( Active )
        WITH CORRESPONDING #( keys )
      RESULT DATA(current).


    DELETE current WHERE Active <> abap_true.
    CHECK current IS NOT INITIAL.
    DATA(winner) = current[ 1 ].

    SELECT FROM zcs01_statistic
      FIELDS data_interface AS DataInterface, class_name AS ClassName
      WHERE active = @abap_true
        AND ( data_interface <> @winner-DataInterface
         OR   class_name     <> @winner-ClassName )
      INTO TABLE @DATA(others).

    MODIFY ENTITIES OF zr_cs01_statistic001 IN LOCAL MODE
      ENTITY statistic
        UPDATE FIELDS ( Active )
        WITH VALUE #( FOR o IN others
                      ( %is_draft     = if_abap_behv=>mk-off
                        DataInterface = o-DataInterface
                        ClassName     = o-ClassName
                        Active        = abap_false ) ).
  ENDMETHOD.

ENDCLASS.
