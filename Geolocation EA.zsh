#!/bin/zsh --no-rcs

####################################################################################################
#
# Geolocation EA
#
####################################################################################################
#
# Description
#
#   Returns the city, region, and country code for the device's public IP address.
#
####################################################################################################
#
# HISTORY
#
#   Version 1.0.0, 12.17.2026, Mike Fredette (@beatlemike)
#
####################################################################################################

####################################################################################################
#
# Do The Thing
#
####################################################################################################

## Get the public IP address
public_ip=$(/usr/bin/curl -L -s --max-time 10 "https://api.ipify.org")

## Look up the location for that IP
location_info=$(/usr/bin/curl -L -s --max-time 10 "http://ip-api.com/xml/${public_ip}")

## Pull each value out of the XML and strip the tags
country_code=$(echo "$location_info" | /usr/bin/grep -o '<countryCode>.*</countryCode>' | /usr/bin/sed 's/<[^>]*>//g')
city=$(echo "$location_info" | /usr/bin/grep -o '<city>.*</city>' | /usr/bin/sed 's/<[^>]*>//g')
region_name=$(echo "$location_info" | /usr/bin/grep -o '<regionName>.*</regionName>' | /usr/bin/sed 's/<[^>]*>//g')

## Build the result
result="${city}, ${region_name} - ${country_code}"

####################################################################################################
#
# Exit
#
####################################################################################################

echo "<result>${result}</result>"
