/// SSL Certificate Checker API client for Dart/Flutter
///
/// SSL Checker is an SSL certificate API that connects to a website and checks its live certificate in seconds. It returns the certificate details, whether the chain verifies to a trusted root and matches the hostname, the negotiated TLS version and cipher, HSTS and OCSP stapling, plus expiry signals: valid or expired, days until expiry, expiring soon and self-signed.
///
/// For more information, visit: https://apiverve.com/marketplace/sslchecker?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_sslchecker;

export 'src/client.dart';
export 'src/models.dart';
