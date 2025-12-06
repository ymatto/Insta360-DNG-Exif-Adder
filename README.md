# Insta360 DNG Exif Adder

This is a quickie Applescript for users of Insta360 cameras who wish to work on their Mac with the DNG-format RAW images these cameras are capable of saving.

You may have noticed that if you pull images from your camera to your Mac, you have both a DNG and INSP file for each image. The DNG is the RAW image, but it lacks some metadata written to the INSP file, including the capture time of the image and GPS data. If you process the DNG images in Insta360 Studio (such as to export merged rectilinear 360 photos), Studio will still read necessary metadata from the INSP. However if you export the DNG from Studio, it will still not write the exported images with the capture time or GPS data.

This script fixes that. It's an AppleScript so unfortunately it will only help you if you're on a Mac.

Here's how you use it:

## Installation

Download the script from this repo.

To use the script, you will also need to install a commandline tool called ExifTool. You can find more info about ExifTool at [https://exiftool.org/](https://exiftool.org/) but the easiest way to install it is using Homebrew. If you've never used Homebrew before, just visit [https://brew.sh/](https://brew.sh/) to get started – or you can use an excellent GUI installation called [Cakebrew](https://www.cakebrew.com/).

The script will look for ExifTool at the default path used by Homebrew, but if you install it elsewhere you can edit the path in the script.

## Running the script

Open the script you downloaded in Script Editor. Either run in directly from there, or export it as an app that can be run standalone.

The script will make sure it has access to ExifTool and then ask you to select the folder where your DNG and INSP files are located. After it finishes, you can then do what you like with the files. If you pull them into Insta360 Studio, you can freely export your DNGs as merged rectilinear DNGs or JPGs with the the right Exif data intact.