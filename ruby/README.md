# Sports Teams API - Ruby Gem

Sports Teams returns facts about every current team in the NBA, NFL, MLB, NHL, MLS and WNBA: league, sport, city, home venue and year founded. Search by team name, nickname or city, or list every team in a league. Paid plans add venue capacity, the official website and team nicknames. Facts only: no live scores, schedules or player stats.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_sportsteams'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_sportsteams
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_sportsteams'

# Initialize the client
client = APIVerve::Sportsteams::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  name: "Lakers",
  league: "nba"
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ name: "Lakers", league: "nba" })
  puts response["data"]
rescue APIVerve::Sportsteams::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Sportsteams::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Sportsteams::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/sportsteams?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/sportsteams?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/sportsteams?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
