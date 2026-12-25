# Ülkeleri Tanıyalım

[![CI](https://github.com/halilozel1903/UlkeleriTaniyalimApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/UlkeleriTaniyalimApp/actions/workflows/ci.yml)

"Let's get to know the countries": a grid of flags that opens a page with the capital, language, currency and calling code of each country. Written in Swift with UIKit.

| Countries | A country |
| :---: | :---: |
| <img src="docs/screenshots/countries.png" width="220" alt="Countries"> | <img src="docs/screenshots/country.png" width="220" alt="A country"> |

## How it works

- [`UlkeList.plist`](UlkeleriTaniyalim/UlkeList.plist) has the countries. To add one, add an entry there and its flag to the asset catalog.
- [`Country.swift`](UlkeleriTaniyalim/Country.swift) decodes the list with `PropertyListDecoder`.
- [`ViewController.swift`](UlkeleriTaniyalim/ViewController.swift) shows the grid with a collection view, and [`UlkeViewController.swift`](UlkeleriTaniyalim/UlkeViewController.swift) shows one country.

## Build

Open `UlkeleriTaniyalim.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.
