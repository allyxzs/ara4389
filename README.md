# 🏃 ARA 4389 · Curator · Series Marathon

[![CI](https://github.com/allyxzs/ara4389/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4389/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4389/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4389/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4389/)

## About
A local-first, trilingual screen agent for **Series Marathon** in the **Curator** role. Explore traditions, etiquette and budget ideas.

- 🏃 Episode queue
- 🏃 Snack breaks
- 🏃 Cliffhanger log
- 🏃 Finale party

## Screenshot
![ARA 4389 screenshot](docs/screenshot.png)

## Demo
![ARA 4389 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: it does not download or redistribute protected works.

## Development
Crystal is the primary language: the tested core lives in `src/ara4389.cr` with specs in `spec/ara4389_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
