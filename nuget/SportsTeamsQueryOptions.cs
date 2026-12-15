using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.SportsTeams
{
    /// <summary>
    /// Query options for the Sports Teams API
    /// </summary>
    public class SportsTeamsQueryOptions
    {
        /// <summary>
        /// Team name, nickname or city, e.g. Lakers, Bronx Bombers or Boston. Use name, league or both
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// League: nba, nfl, mlb, nhl, mls or wnba
        /// </summary>
        [JsonProperty("league")]
        public string League { get; set; }
    }
}
