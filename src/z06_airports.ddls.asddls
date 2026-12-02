@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK   // here we can give access check on cds , normally it is Not required
@EndUserText.label: 'ACCESS AUTHORIZATION CHECK'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_AIRPORTS as select from /dmo/airport
{
    key airport_id as AirportId,
    name as Name,
    city as City,
    country as Country
}
