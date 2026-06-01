# ClearML — Experiment Tracking

## Port Map
| Container           | Host Port(s)        | Container Port(s) | Protocol | Notes                                  |
|---------------------|---------------------|-------------------|----------|----------------------------------------|
| clearml-webserver   | 0.0.0.0:8080 → 80   | 80                | TCP      | Web UI exposed on host port 8080       |
| clearml-webserver   | [::]:8080 → 80      | 80                | TCP      | IPv6 Web UI                            |
| clearml-webserver   | —                   | 8008              | TCP      | Internal container port only           |
| clearml-webserver   | —                   | 8080–8081         | TCP      | Internal container port range          |
| clearml-apiserver   | 0.0.0.0:8008 → 8008 | 8008              | TCP      | API exposed on host port 8008          |
| clearml-apiserver   | [::]:8008 → 8008    | 8008              | TCP      | IPv6 API                               |
| clearml-apiserver   | —                   | 8080–8081         | TCP      | Internal container port range          |
| clearml-redis       | —                   | 6379              | TCP      | Internal Redis service                 |
| clearml-elastic     | —                   | 9200              | TCP      | Elasticsearch API                      |
| clearml-elastic     | —                   | 9300              | TCP      | Elasticsearch cluster communication    |
| clearml-mongo       | —                   | 27017             | TCP      | MongoDB internal database              |
| clearml-fileserver  | 0.0.0.0:8081 → 8081 | 8081              | TCP      | Fileserver exposed on host port 8081   |
| clearml-fileserver  | [::]:8081 → 8081    | 8081              | TCP      | IPv6 fileserver                        |
| clearml-fileserver  | —                   | 8008              | TCP      | Internal container port only           |
| clearml-fileserver  | —                   | 8080              | TCP      | Internal container port only           |

## Related
- [[Nginx]]
- [[Epyc Server]]
