# Reading the results

T5 is urgent in the label set but the rule misses it. Review single-user critical incidents before routing.

## Metric definitions

- **True positives** uses `sum(expected='urgent' AND predicted='urgent')`.
- **Urgent precision** uses `round(1.0*sum(expected='urgent' AND predicted='urgent')/sum(predicted='urgent'),2)`.
- **Urgent recall** uses `round(1.0*sum(expected='urgent' AND predicted='urgent')/sum(expected='urgent'),2)`.
