@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZCS01_ORDERLOG'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_CS01_ORDERLOG
  as select from zcs01_orderlog as orderlog
  // Statusbezeichnung in der Anmeldesprache lesen.
  association [0..1] to ZI_CS01_STATUS_VH as _Status on $projection.NewStatus = _Status.Status
{
  key log_id                as LogID,
      customerid            as Customerid,
      orderid               as Orderid,
      old_status            as OldStatus,
      new_status            as NewStatus,
      reason                as Reason,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,

      _Status
}
