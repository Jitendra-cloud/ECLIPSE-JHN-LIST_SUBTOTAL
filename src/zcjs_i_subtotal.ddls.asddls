@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CSR: Global Parameters'
//@Metadata.allowExtensions: true

define root view entity ZCJS_I_SUBTOTAL
  as select from /dmo/a_travel_d
{
  key travel_uuid           as TravelUuid,
      travel_id             as TravelId,
      agency_id             as AgencyId,
      customer_id           as CustomerId,
      begin_date            as BeginDate,
      end_date              as EndDate,
      //      @DefaultAggregation: #SUM
      booking_fee           as BookingFee,
      //      @DefaultAggregation: #SUM
      total_price           as TotalPrice,
      currency_code         as CurrencyCode,
      description           as Description,
      overall_status        as OverallStatus,
      local_created_by      as LocalCreatedBy,
      local_created_at      as LocalCreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt
}
