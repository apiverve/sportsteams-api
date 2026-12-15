# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_sportsteams"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Sports Teams API - Ruby Client"
  spec.description   = "Sports Teams returns facts about every current team in the NBA, NFL, MLB, NHL, MLS and WNBA: league, sport, city, home venue and year founded. Search by team name, nickname or city, or list every team in a league. Paid plans add venue capacity, the official website and team nicknames. Facts only: no live scores, schedules or player stats."
  spec.homepage      = "https://apiverve.com/marketplace/sportsteams?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/sportsteams-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/sportsteams"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
