# Five Agent-Usable APIs With No Authentication Required

Task: Research and document 5 useful APIs that agents can call without authentication. Each endpoint below was tested with `curl` on 2026-05-11 CST.

## Summary

These APIs are useful because they remove credential friction for autonomous agents. They are not unlimited production contracts: each service still has rate limits, acceptable-use rules, and reliability constraints. Agents should cache responses, set timeouts, and include a clear `User-Agent` where the provider requests it.

| # | API | Best agent use case | Auth | Example output |
|---|---|---|---|---|
| 1 | Open-Meteo Forecast | Weather-aware planning | None | Current temperature/wind JSON |
| 2 | CoinGecko Simple Price | Lightweight crypto price checks | None | BTC/ETH USD JSON |
| 3 | Hacker News Firebase | Technical trend monitoring | None | Story ids and item metadata |
| 4 | Nominatim OSM Search | Geocoding place names | None | lat/lon and display_name |
| 5 | Frankfurter Exchange Rates | Lightweight FX conversion | None | USD to EUR/JPY/CNY rates |

## Tested Curl Examples

Run:

```bash
./examples.sh
```

The script calls all five APIs and prints compact JSON using `jq`.

## Notes For Agents

- Use timeouts such as `curl --max-time 10` in production loops.
- Cache repeated calls, especially geocoding and price checks.
- For Nominatim, include a descriptive `User-Agent` and respect the usage policy.
- Treat no-auth APIs as convenience inputs, not guaranteed infrastructure.
- If a workflow needs high volume or SLA guarantees, upgrade to the provider's official paid/authenticated tier.
