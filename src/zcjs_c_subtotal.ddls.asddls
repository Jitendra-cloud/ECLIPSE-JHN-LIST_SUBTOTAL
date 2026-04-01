@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection: List Report with Subtotal'
@Metadata.allowExtensions: true
define root view entity zcjs_c_subtotal
  provider contract transactional_query
  as projection on ZCJS_I_SUBTOTAL
{
  key TravelUuid,
      TravelId,
      AgencyId,
      CustomerId,
      BeginDate,
      EndDate,
      @DefaultAggregation: #SUM
      BookingFee,
      TotalPrice,
      CurrencyCode,
      Description,
      OverallStatus,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}
