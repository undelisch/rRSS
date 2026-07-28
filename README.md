# rRSS · Podcast XML Snippet Generator for RSS feed files 

A simple R Shiny tool to create an XML snippet for your Podcast's RSS feed. Just enter the info like title etc. – even lets you load a file. The duration in h:mm:ss has to be entered manually, because I only wanted to use standard packages for this project. But it is possible to also read that from the file using av package. I will integrate av in a future version or branch, maybe. ;^)

## Screenshot 

![rRSS screenshot](screenshot.png)

rRSS is a small [Shiny](https://shiny.posit.co/) application that helps podcast creators quickly generate valid XML snippets for new podcast episodes.

Instead of manually editing podcast RSS feed XML, rRSS provides a simple interface where you enter episode metadata and instantly receive a ready-to-use `<item>` block for your podcast feed.

## Features

- **Simple episode metadata editor**
  - Episode title
  - Description
  - Publishing date
  - Publishing time
  - Audio file URL
  - Local MP3 file selection

- **Automatic XML generation**
  - Creates a podcast RSS `<item>` snippet from your inputs
  - Formats publication dates according to podcast RSS requirements
  - Includes audio enclosure metadata
  - Supports iTunes duration fields

- **One-click copying**
  - Copy the generated XML snippet directly to your clipboard

- **Lightweight and self-contained**
  - Built with R and Shiny
  - Runs locally in your browser
  - No database or external service required

## Why?

Editing podcast RSS feeds manually is error-prone. I was asked by a supporter to write this little tool, so I did. I hope you like it! 
This purposefully only uses standard packages in R, hence you have to enter some data manually. E.g. for extraction of duration, we would need the av package in R. I wanted to keep the code accessible though and very minimal. Feel free to make your own or wait until I find the time to implement it. For now, this works on my machine ;-) 

## Installation

You need rbase and shiny. 
Open the project in Rstudio and run the app, it will appear in the integrated browser window. It can also be run standalone in another browser. 

## Usage

1. Enter the episode information:
   - Title of the episode 
   - Description of the episode 
   - Publication date and time
   - MP3 URL (mp3 file http(s) address on your server) 
   - Duration (h:mm:ss format) 

2. Select a local MP3 file to extract file size in bytes automatically, so you do not have to convert that or read it out elsewhere manually.
   
3. Review the generated XML snippet.

4. Click **Copy XML**.

5. Paste the generated `<item>` block into your podcast RSS feed.

## Example Output

The generated XML follows this general structure:

```xml
<item>
    <title>Episode title</title>
    <description>Episode description</description>
    <pubDate>Mon, 01 Jan 2026 10:00:00 UTC</pubDate>
    <enclosure 
        url="https://example.com/audio.mp3"
        type="audio/mpeg"
        length="1234567" />
    <itunes:duration>12:20</itunes:duration>
    <guid isPermaLink="false">mypod123</guid>
</item>
```

## Technical Notes

- The application is written in R using the Shiny framework.
- Maximum upload size is configured to 100 MB.
- Generated XML is intended to be inserted into an existing podcast RSS feed.

## License

This project is licensed under the MIT License.

Copyright (c) 2026 undelisch

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is furnished 
to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
