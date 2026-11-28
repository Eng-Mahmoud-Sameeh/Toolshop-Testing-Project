"""
Loads the Toolshop catalogue (brands, categories, products) from the public REST API
into a local SQLite database, so it can be checked with plain SQL.

Usage:
    python scripts/load_api_data.py                      # main API  -> toolshop.db
    python scripts/load_api_data.py --api https://api-with-bugs.practicesoftwaretesting.com
    python scripts/load_api_data.py --from-json data.json   # offline, from a saved export

Only the Python standard library is used (urllib, json, sqlite3).
"""
import argparse
import json
import sqlite3
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_API = "https://api.practicesoftwaretesting.com"


def get_json(api, path):
    request = urllib.request.Request(
        api + path,
        headers={"Accept": "application/json", "User-Agent": "toolshop-db-checks/1.0"},
    )
    with urllib.request.urlopen(request, timeout=30) as response:
        return json.loads(response.read().decode("utf-8"))


def fetch_all_products(api):
    """Reads every page of /products, for normal products and for rentals."""
    products = {}
    for extra in ("", "&is_rental=true"):
        page, last_page = 1, 1
        while page <= last_page:
            data = get_json(api, f"/products?page={page}{extra}")
            last_page = data["last_page"]
            for p in data["data"]:
                products[p["id"]] = p
            page += 1
    return list(products.values())


def fetch_from_api(api):
    return {
        "brands": get_json(api, "/brands"),
        "categories": get_json(api, "/categories"),
        "products": fetch_all_products(api),
    }


def create_tables(db):
    db.executescript((ROOT / "schema" / "01_create_tables.sql").read_text(encoding="utf-8"))


def insert_data(db, data):
    db.executemany(
        "INSERT INTO brands (id, name, slug) VALUES (?, ?, ?)",
        [(b["id"], b["name"], b["slug"]) for b in data["brands"]],
    )
    db.executemany(
        "INSERT INTO categories (id, parent_id, name, slug) VALUES (?, ?, ?, ?)",
        [(c["id"], c.get("parent_id"), c["name"], c["slug"]) for c in data["categories"]],
    )
    db.executemany(
        """INSERT INTO products (id, name, price, brand_id, category_id, is_rental, in_stock,
                                 is_location_offer, co2_rating, is_eco_friendly)
           VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)""",
        [
            (
                p["id"], p["name"], p.get("price"),
                (p.get("brand") or {}).get("id"),
                (p.get("category") or {}).get("id"),
                int(bool(p.get("is_rental"))), int(bool(p.get("in_stock"))),
                int(bool(p.get("is_location_offer"))), p.get("co2_rating"),
                int(bool(p.get("is_eco_friendly"))),
            )
            for p in data["products"]
        ],
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--api", default=DEFAULT_API, help="API base URL")
    parser.add_argument("--db", default=str(ROOT / "toolshop.db"), help="SQLite file to create")
    parser.add_argument("--from-json", help="load from a saved JSON export instead of the API")
    parser.add_argument("--save-json", help="also save the downloaded data to this JSON file")
    args = parser.parse_args()

    if args.from_json:
        data = json.loads(Path(args.from_json).read_text(encoding="utf-8"))
        source = args.from_json
    else:
        data = fetch_from_api(args.api)
        source = args.api
        if args.save_json:
            Path(args.save_json).parent.mkdir(parents=True, exist_ok=True)
            Path(args.save_json).write_text(json.dumps(data, indent=2), encoding="utf-8")

    db_path = Path(args.db)
    db_path.unlink(missing_ok=True)
    with sqlite3.connect(db_path) as db:
        create_tables(db)
        insert_data(db, data)

    print(f"Loaded from {source} into {db_path.name}: "
          f"{len(data['brands'])} brands, {len(data['categories'])} categories, "
          f"{len(data['products'])} products")


if __name__ == "__main__":
    main()
