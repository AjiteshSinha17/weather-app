# API response fixture plan

Use synthetic OpenWeatherMap responses for future parser tests, without network access or credentials.

| Fixture | Review expectation |
| --- | --- |
| Valid metric response | City and Celsius temperature map correctly |
| Missing optional field | Decide on a fallback rather than crashing |
| HTTP 401 | Distinguish invalid credentials from city lookup failure |
| HTTP 429 | Avoid immediate repeated requests |

Keep fixtures free of real keys. These are proposed tests, not executed results.
