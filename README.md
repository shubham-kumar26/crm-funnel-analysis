# Where do property buyers drop out of the funnel, and what should we change first?

*A product-analytics case on a fictional CRM sample dataset (2,710 site visits after removing 60 duplicate rows, 1 June to 23 November 2026, from a Delhi NCR resale property brokerage assignment). It is not real company data, and the dataset itself is not included in this repository. All numbers below were computed in SQL: see [funnel.sql](funnel.sql).*

## The question
Buyers come through channel partners (CPs), visit a property, may revisit, make an offer, book with a token and register. Visit-to-booking conversion is only 4.9%, and a quarter of bookings are forfeited. Which stage should the team fix first?

## The funnel
| Stage | Count | Conversion from previous stage |
|---|---|---|
| Scheduled visit | 2,710 | n/a |
| Visit done | 1,759 | 65% |
| Offer made | 141 | 8% of done visits |
| Booked | 133 | 94% of offers |
| Registered | 71 | 53% of bookings |
| Forfeited | 33 | 25% of bookings |

29 bookings are still at "agreement pending". The two biggest losses are before the visit (726 no-shows, 27% of scheduled) and between a completed visit and an offer (1,759 down to 141).

## What the data says
1. **Feedback predicts booking.** Visits marked "Liked" book at 20.4%, "Price high" at 6.7% and "Thinking" at 5.9%. The 461 completed visits with no feedback produced no bookings at all, so the team cannot tell why those buyers left.
2. **Revisits go with much higher booking rates.** Done visits with no revisit book at 4.5%, one revisit 10.6%, two revisits 19.5% and three revisits 23.1%.
3. **"Thinking" buyers are rarely followed up.** 177 of the 269 "Thinking" visits had no revisit. Those booked at 4.5% (8 of 177), against 8.7% (8 of 92) for "Thinking" buyers who did revisit.
4. **No-shows and forfeits differ by locality.** Indirapuram has the highest no-show rate (33.7%) but a low forfeit rate (7.1% on 14 bookings). Golf Course Ext (50% forfeits on 16 bookings), Noida Expressway (40% on 10) and Crossings Republik (40% on 15) lose the most bookings after payment.

## Recommendation: fix follow-up of "Thinking" buyers first
It is the cheapest change with the clearest signal. When a visit is marked "Thinking", the CRM should schedule a second visit within 7 days and alert the RM if none is booked.

- **Rough impact:** moving a fifth of the 269 "Thinking" buyers (about 54) to a second visit would lift their booking rate from about 4.5% toward 8.7%, which is about 2 extra bookings over the six months of data. This is a small number, because "Thinking" is a small group.
- **Caution:** revisits may not cause bookings. Buyers who are already interested are more likely to come back. The recommendation should be tested, not assumed.

## How I would test it
Split "Thinking" visits by RM or by week, apply the 7-day follow-up rule to one group only, and compare the share that books a second visit and the booking rate after 60 days. With about 45 "Thinking" visits a month, a test needs several months, so I would also track the leading indicator (second visit scheduled within 7 days).

## Next two fixes
- **Make feedback mandatory** before a visit can be marked done. 26% of completed visits have none.
- **Call buyers within 48 hours of the token payment**, starting with Golf Course Ext and Noida Expressway, to cut forfeits.

## Data gaps that limit this analysis
- 60 exact duplicate rows, and inconsistent locality spelling (upper and lower case variants).
- 111 visits with no RM assigned.
- No reason recorded for forfeits, cancellations or no-shows.
- Token amounts take only four values (25k, 50k, 100k, 200k), which suggests defaults.
- Only 133 bookings, so segment-level rates (a single locality or CP) are noisy.
