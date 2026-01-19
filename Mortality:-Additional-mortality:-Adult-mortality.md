# Additional mortality

There are different ways to implement additional mortality for feeding fish:

- `ANNUAL` if the `mortality.additional.rate.spX` parameter is defined.
- `BY_DT` if the `mortality.additional.rate.bytDt.file.spX` parameter is defined.
- `BY_DT_BY_AGE` if the `mortality.additional.rate.byDt.byAge.file.spX` parameter is defined.
- `BY_DT_BY_SIZE` if the `mortality.additional.rate.byDt.bySize.file.spX` parameter is defined.

## Annual mortality

In this case, additional mortality varies on a yearly basis. Three parameters control this yearly variability:

- `mortality.additional.rate.spX` provides the mortality rate (in $year^{-1}$)
- `mortality.additional.rate.log.spX`: provides the value **in log** mode
- `mortality.additional.rate.shift.spX` provides the years when the value change

>[!CAUTION]
> Only one of the `mortality.additional.rate.spX` or `mortality.additional.rate.log.spX` must be defined!

If the `mortality.additional.rate.shift.spX` is not defined, then `mortality.additional.rate.spX` and `mortality.additional.rate.log.spX` expect one value, which will be used for the whole simulation.

If the `mortality.additional.rate.shift.spX` is defined and contains $N$ values, then `mortality.additional.rate.spX` and `mortality.additional.rate.log.spX` expect $N+1$ values. For example, if the shift values are `2, 5` and the mortality rates are `0.01, 0.02 and 0.03`, the first value will be used between year 0 and 2, the second value between years 2 and 5, and the third value will be used between years 5 and the last year of the simulation.
