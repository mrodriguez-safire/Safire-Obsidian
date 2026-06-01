# Nginx Proxy Manager

## Port Map
| Container           | Host Port(s)      | Container Port(s) | Protocol | Notes                   |
| ------------------- | ----------------- | ----------------- | -------- | ----------------------- |
| nginx-proxy-manager | 0.0.0.0:80 → 80   | 80                | TCP      | HTTP traffic            |
| nginx-proxy-manager | 0.0.0.0:81 → 81   | 81                | TCP      | NPM admin web interface |
| nginx-proxy-manager | 0.0.0.0:443 → 443 | 443               | TCP      | HTTPS traffic           |
| nginx-proxy-manager | [::]:80 → 80      | 80                | TCP      | IPv6 HTTP               |
| nginx-proxy-manager | [::]:81 → 81      | 81                | TCP      | IPv6 admin interface    |
| nginx-proxy-manager | [::]:443 → 443    | 443               | TCP      | IPv6 HTTPS              |

## Adding Local SSL Certificates
```bash
brew install mkcert
brew install nss
mkcert -install
```

## Related
- [[WireGuard]]
- [[Ubiquity Dream Pro Max]]
