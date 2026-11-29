# Interactions between repos

Who calls, reads or publishes to whom. This sets the order of delivery: the provider ships before the consumer.

<!--
| From | To | How | Notes |
|---|---|---|---|
| `app` | `api` | HTTP, `/v1/*` | auth token passes through unchanged |
| `notes` | `site` | build reads `notes/published/` | |
-->
