SELECT
    sum(expected='urgent' AND predicted='urgent') AS "True positives",
    round(1.0*sum(expected='urgent' AND predicted='urgent')/sum(predicted='urgent'),2) AS "Urgent precision",
    round(1.0*sum(expected='urgent' AND predicted='urgent')/sum(expected='urgent'),2) AS "Urgent recall"
FROM result;
