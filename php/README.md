# Sports Teams API - PHP Package

Sports Teams returns facts about every current team in the NBA, NFL, MLB, NHL, MLS and WNBA: league, sport, city, home venue and year founded. Search by team name, nickname or city, or list every team in a league. Paid plans add venue capacity, the official website and team nicknames. Facts only: no live scores, schedules or player stats.

## Installation

Install via Composer:

```bash
composer require apiverve/sportsteams
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Sportsteams\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'name' => 'Lakers',
    'league' => 'nba'
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Sportsteams\Client;
use APIVerve\Sportsteams\Exceptions\APIException;
use APIVerve\Sportsteams\Exceptions\ValidationException;

try {
    $response = $client->execute(['name' => 'Lakers', 'league' => 'nba']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "Lakers",
    "league": null,
    "count": 1,
    "teams": [
      {
        "id": "tm_0soq2b34",
        "name": "Los Angeles Lakers",
        "league": "NBA",
        "leagueName": "National Basketball Association",
        "sport": "basketball",
        "city": "Los Angeles",
        "venue": "Crypto.com Arena",
        "founded": 1946,
        "description": "American professional basketball team",
        "capacity": 19060,
        "website": "http://www.nba.com/lakers/",
        "nicknames": [
          "Lakers",
          "Purple and Gold",
          "L.A. Lakers",
          "LA Lakers",
          "Minneapolis Lakers",
          "The Lake Show"
        ]
      }
    ],
    "dataAsOf": "2026-12-04"
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/sportsteams?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/sportsteams?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/sportsteams?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
