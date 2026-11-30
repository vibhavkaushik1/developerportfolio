#!/usr/bin/env python3
"""
API Interaction Script
Student : Vibhav Kaushik
Roll No : 2601660020
Course Outcome : CO3

This script fetches data from a public API (JSONPlaceholder)
and saves the response as a JSON file.
"""

import json
import urllib.request
import urllib.error
from datetime import datetime

API_URL = "https://jsonplaceholder.typicode.com/users"
OUTPUT_FILE = "api_response.json"

def fetch_data(url: str) -> list:
    """Fetch JSON data from the given URL."""
    try:
        with urllib.request.urlopen(url, timeout=10) as response:
            data = response.read().decode("utf-8")
            return json.loads(data)
    except urllib.error.URLError as e:
        print(f"Network error: {e}")
        return []
    except json.JSONDecodeError as e:
        print(f"JSON decode error: {e}")
        return []

def save_json(data: list, filename: str) -> None:
    """Save data to a JSON file with nice formatting."""
    with open(filename, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=4, ensure_ascii=False)
    print(f"Data saved to {filename}")

def main():
    print("=" * 50)
    print("API Interaction Script")
    print(f"Student : Vibhav Kaushik")
    print(f"Roll No : 2601660020")
    print(f"Time    : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("=" * 50)
    print(f"Fetching data from: {API_URL}")

    users = fetch_data(API_URL)

    if users:
        print(f"Successfully fetched {len(users)} users.")
        save_json(users, OUTPUT_FILE)

        # Display a small sample
        print("\n--- Sample (first 2 users) ---")
        for user in users[:2]:
            print(f"ID   : {user.get('id')}")
            print(f"Name : {user.get('name')}")
            print(f"Email: {user.get('email')}")
            print(f"City : {user.get('address', {}).get('city')}")
            print("-" * 30)
    else:
        print("No data received. Check your internet connection.")

if __name__ == "__main__":
    main()
