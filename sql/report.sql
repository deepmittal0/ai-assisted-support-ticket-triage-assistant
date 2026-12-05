SELECT ticket, expected, CASE WHEN blocked = 1 AND impact = 'team' THEN 'urgent' ELSE 'normal' END AS predicted
FROM observations
ORDER BY ticket;
