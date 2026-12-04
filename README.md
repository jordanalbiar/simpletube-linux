# SimpleTube for Linux

SimpleTube is a YouTube player for Linux, version 1.0.1. Search, play, queue, download, and keep favorites, history, following, and playlists, in one desktop app. The window mirrors the Android app: black background, search row, icon row, playing line, subs and following pills, now-playing bar, 16:9 player, big SimpleTube logo, discovery pills, and a bottom toolbar.

## Install

The AppImage is 108 MB, so it ships in 5 parts under `linux/`. Two ways to get it.

One step: download `linux/install-linux.sh`, open a terminal in the same folder, and run `bash install-linux.sh`. It downloads all 5 parts, joins them, checks the file, and makes it runnable.

By hand: download all 5 part files plus `linux/join-appimage.sh` into one folder, then run `bash join-appimage.sh`. It joins the parts and checks the MD5.

Then double click `SimpleTube-1.0.1-x86_64.AppImage` to run it. No install step, no sign in.

MD5 of the joined AppImage: `fa18187be446d853d15152b9d090ebf7`

## Requirements

- Linux x86_64, Ubuntu or similar
- libfuse2, for running AppImages (on Ubuntu: `sudo apt install libfuse2`)
- libavcodec60, for playing downloaded videos inside the app (on Ubuntu 24.04: `sudo apt install libavcodec60`). The YouTube embed player does not need it.

Downloads go to `~/Downloads/SimpleTube` by default. Settings, favorites, history, following, and playlists live in `~/.config/simpletube/`.

## What it does

- Search YouTube, sort by recent, popular, viewed, or relevance, with view counts
- PLAY plays the first result and always says what happened: search failed with the error, no results, or playing
- Online play is the YouTube embed first, with a direct stream fallback in the same player when the embed errors or never starts, and the status line says which path is playing (embed or direct stream)
- Age-restricted videos offer Load with NSFWYouTube on the player, same as Android v2.31, standard embed stays the default
- Queue, downloads with full quality video plus audio join, favorites with IMPORT LINK (public YouTube playlist, up to 500 videos), history, following with per channel mute bells, playlists, watch later, logs
- TRENDING, LIVE, and NEW MUSIC discovery pills, SUBSCRIPTIONS feed pill with a live count badge, FOLLOWING pill with the followed channel count
- Settings: proxy mode, quality cap, download folder, plus AUD audio-only and AUTO autoplay-next toggles

## What it does not do

No widgets, no picture in picture, no background audio with the window closed, no play while downloading, no voice search, no wake word, no car service, no RESUME overlay on the paused player. Those are out of scope for v1.0.1.

## Built with

Java 17 and JavaFX 21, NewPipeExtractor 0.27.1, bundled static ffmpeg 7.0.2 for the download join. Source is in `src/`.
