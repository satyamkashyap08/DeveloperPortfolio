#!/usr/bin/env python3
"""Fetch a sample post from JSONPlaceholder and save the JSON response."""
import json
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

URL = "https://jsonplaceholder.typicode.com/posts/1"
OUTPUT = Path(__file__).with_name("response.json")

def main():
    request = Request(URL, headers={"User-Agent": "DeveloperPortfolio/1.0"}, method="GET")
    try:
        with urlopen(request, timeout=15) as response:
            status = response.status
            data = json.loads(response.read().decode("utf-8"))
    except HTTPError as exc:
        print(f"HTTP error: {exc.code} {exc.reason}")
        return
    except (URLError, TimeoutError) as exc:
        print(f"Request failed: {exc}")
        return
    except json.JSONDecodeError:
        print("The API returned invalid JSON.")
        return
    OUTPUT.write_text(json.dumps(data, indent=4) + "\n", encoding="utf-8")
    print(f"HTTP status: {status}")
    print(json.dumps(data, indent=4))
    print(f"Saved response to: {OUTPUT}")

if __name__ == "__main__":
    main()
