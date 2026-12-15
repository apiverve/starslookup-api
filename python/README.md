Stars Lookup API
============

Stars Lookup retrieves physical and positional stellar data by star name or astronomical classification. Query individual stars or filter by spectral class to obtain mass in kilograms, distance in light-years, and stellar type.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-starslookup.svg)](https://pypi.org/project/apiverve-starslookup/)

This is a Python wrapper for the [Stars Lookup API](https://apiverve.com/marketplace/starslookup?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-starslookup
```

Using `pip3`:

```bash
pip3 install apiverve-starslookup
```

---

## Configuration

Before using the Stars Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_starslookup.apiClient import StarslookupAPIClient

# Initialize the client with your APIVerve API key
api = StarslookupAPIClient("[YOUR_API_KEY]")

query = { "name": "Sirius" }

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The Stars Lookup API documentation is found here: [https://docs.apiverve.com/ref/starslookup](https://docs.apiverve.com/ref/starslookup?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_starslookup.apiClient import StarslookupAPIClient

# Initialize the client with your APIVerve API key
api = StarslookupAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = { "name": "Sirius" }
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "starName": "Sirius",
    "mass": 4.10331e+30,
    "diameter": 2389478,
    "galX": -5.895,
    "galY": -6.152,
    "galZ": -1.167,
    "dist": 8.6,
    "starType": "A1(V)",
    "temp": 10014,
    "color": "0xbaccff",
    "mag": -1.44,
    "absMag": 1.45,
    "ra": 6.752481,
    "dec": -16.716116,
    "constellation": "CMa",
    "hip": 32349,
    "hd": 48915,
    "bayer": "Alpha Canis Majoris",
    "flamsteed": "9 Canis Majoris",
    "properName": "Sirius"
  }
}
```

---

## Error Handling

The API client provides comprehensive error handling through the `StarslookupAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_starslookup.apiClient import StarslookupAPIClient, StarslookupAPIClientError

api = StarslookupAPIClient("[YOUR_API_KEY]")

query = { "name": "Sirius" }

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except StarslookupAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_starslookup.apiClient import StarslookupAPIClient, StarslookupAPIClientError

api = StarslookupAPIClient("[YOUR_API_KEY]")

query = { "name": "Sirius" }

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except StarslookupAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_starslookup.apiClient import StarslookupAPIClient, StarslookupAPIClientError

query = { "name": "Sirius" }

# Using context manager ensures proper cleanup
with StarslookupAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except StarslookupAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_starslookup.apiClient import StarslookupAPIClient

# Enable debug mode
api = StarslookupAPIClient("[YOUR_API_KEY]", debug=True)

query = { "name": "Sirius" }

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_starslookup.apiClient import StarslookupAPIClient

api = StarslookupAPIClient("[YOUR_API_KEY]")

query = { "name": "Sirius" }

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
