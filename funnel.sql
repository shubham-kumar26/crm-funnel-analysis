-- Table: visits (the Visits tab of the CRM sample data, 60 duplicate rows removed, locality names standardised)
-- booked = booking_status is not null

-- 1. Funnel
SELECT 'scheduled' stage, COUNT(*) n FROM visits
UNION ALL SELECT 'done', COUNT(*) FROM visits WHERE visit_status='Done'
UNION ALL SELECT 'revisit', COUNT(*) FROM visits WHERE visit_status='Done' AND revisit_count>=1
UNION ALL SELECT 'offer', COUNT(*) FROM visits WHERE offer_price_lakh IS NOT NULL
UNION ALL SELECT 'booked', COUNT(*) FROM visits WHERE booking_status IS NOT NULL
UNION ALL SELECT 'registered', COUNT(*) FROM visits WHERE booking_status='Registered'
UNION ALL SELECT 'forfeited', COUNT(*) FROM visits WHERE booking_status='Forfeited';

-- 2. Booking rate of done visits by number of revisits
SELECT revisit_count, COUNT(*) done_visits,
       SUM(booking_status IS NOT NULL) bookings,
       ROUND(100.0*SUM(booking_status IS NOT NULL)/COUNT(*),1) booking_pct
FROM visits WHERE visit_status='Done' GROUP BY revisit_count ORDER BY revisit_count;

-- 3. Booking rate by feedback code
SELECT COALESCE(feedback,'(none)') feedback, COUNT(*) done_visits,
       SUM(booking_status IS NOT NULL) bookings,
       ROUND(100.0*SUM(booking_status IS NOT NULL)/COUNT(*),1) booking_pct
FROM visits WHERE visit_status='Done' GROUP BY 1 ORDER BY done_visits DESC;

-- 4. No-show and forfeit rate by locality
SELECT locality, COUNT(*) scheduled,
       ROUND(100.0*SUM(visit_status='No-show')/COUNT(*),1) noshow_pct,
       SUM(booking_status IS NOT NULL) bookings,
       ROUND(100.0*SUM(booking_status='Forfeited')/NULLIF(SUM(booking_status IS NOT NULL),0),1) forfeit_pct
FROM visits GROUP BY locality HAVING COUNT(*)>=100 ORDER BY noshow_pct DESC;

-- 5. Of "Thinking" visits, how many had a revisit?
SELECT revisit_count>=1 AS had_revisit, COUNT(*) n, SUM(booking_status IS NOT NULL) bookings
FROM visits WHERE visit_status='Done' AND feedback='Thinking' GROUP BY 1;
