-- Rank synthetic tickets for human triage.
SELECT ticket, CASE WHEN blocked=1 AND impact='team' THEN 'urgent' WHEN blocked=1 THEN 'high' ELSE 'normal' END AS priority
FROM observations
ORDER BY ticket;
