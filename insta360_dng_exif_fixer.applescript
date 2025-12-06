(*
This script processes a set of images taken directly from an Insta360 X2 camera. When shooting raw images, these cameras write out both an INSP file and a DNG raw image file. Some crucial metadata is only written in the INSP, not the DNG, and the Insta360 Studio software fails to write that metadata to DNGs even when exported from there.

Running this script on a folder of images copies capture time and GPS EXIF data from the INSP files to the DNGs, so that it is always included from then on, even if you are working with the DNGs.
*)

-- EDIT USER SETTINGS HERE ===============================

property exiftool_path : "/opt/homebrew/bin/exiftool"

-- =======================================================


-- Handlers

to copy_tags_from_insp(this_dng_file_path)
	tell application "Finder"
		set insp_file_path to (text 1 thru -5 of this_dng_file_path) & ".insp"
		log "Looking for: " & insp_file_path as string
		try
			set insp_file to POSIX file insp_file_path as alias
		on error m
			log "INSP not found"
			return false
		end try
		log "Copying metadata from INSP..."
		set exif_flags to " -DateTimeOriginal -CreateDate -GPSVersionID -GPSLatitudeRef -GPSLongitudeRef -GPSAltitudeRef -GPSAltitude -GPSLatitude -GPSLongitude -GPSPosition "
		set shell_command to exiftool_path & " -preserve -overwrite_original -tagsfromfile " & (quoted form of insp_file_path) & exif_flags & (quoted form of this_dng_file_path)
		try
			do shell script shell_command
		on error m
			log m
			return false
		end try
	end tell
	return true
end copy_tags_from_insp


-- Begin execution

try
	POSIX file exiftool_path as alias exists
on error m
	error "Could not find ExifTool at:" & return & exiftool_path & return & return & "You can easily install ExifTool by using Homebrew, visit https://brew.sh to get started." & return & return & "Or if you've already installed ExifTool, update the path in this script."
end try

display dialog "Please choose the folder containing the DNG and INSP images you downloaded from your Insta360 camera." & return & return & "The capture time and GPS EXIF data from the INSPs will be written to the corresponding DNGs."

set this_folder to choose folder with prompt "Choose the folder containing the Insta360 DNG and INSP images:"
-- log POSIX path of this_folder

tell application "Finder"
	set this_folder_name to name of this_folder
	set file_list to (get every file in this_folder)
end tell

set file_list_length to length of file_list
set progress description to "Processing DNG files in folder: " & this_folder_name
set progress additional description to "Getting ready..."
set progress total steps to length of file_list
set progress completed steps to 0

set dngs_processed to 0
set dngs_failed to 0
set failed_dngs to {}
repeat with i from 1 to file_list_length
	set progress completed steps to i
	set progress additional description to "Processing file " & i & " of " & file_list_length
	set this_file to item i of file_list
	set this_file_path to POSIX path of (this_file as alias)
	log this_file_path
	if name extension of this_file as string is "dng" then
		if my copy_tags_from_insp(this_file_path) then
			set dngs_processed to dngs_processed + 1
		else
			set dngs_failed to dngs_failed + 1
			set end of failed_dngs to name of this_file as string
		end if
	end if
end repeat
set complete_message to (dngs_processed as string) & " DNG images processed successfully!"
if dngs_failed > 0 then
	set complete_message to complete_message & return & return & (dngs_failed as string) & " DNG images could not be processed:"
	repeat with a in failed_dngs
		set complete_message to complete_message & return & "          " & a
	end repeat
end if
display dialog complete_message
