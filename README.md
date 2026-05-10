# clearning-map-api-def

Protocol Buffers API definitions for [clearning-map](https://github.com/jonhdark1024/clearning-map), a cryptocurrency liquidation heatmap system.

## Services

- **CandleService** - OHLCV K-line data queries (`GET /v1/candles`)
- **HeatmapService** - Liquidation heatmap data (`GET /v1/heatmap`)
- **HealthService** - Health check (`GET /health`)

## Usage

```go
import (
    v1 "github.com/jonhdark1024/clearning-map-api-def/pb"
)
```

## Generate

```bash
make proto
```
