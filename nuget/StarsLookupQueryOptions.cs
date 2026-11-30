using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.StarsLookup
{
    /// <summary>
    /// Query options for the Stars Lookup API
    /// </summary>
    public class StarsLookupQueryOptions
    {
        /// <summary>
        /// The name of the star (e.g., Sirius). IAU proper names (Rigil Kentaurus), Bayer designations (Alpha Orionis or alf Ori), Flamsteed numbers (58 Ori), HD and HIP numbers (HD 48915) and common names (Sun, North Star) are also accepted
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }
    }
}
