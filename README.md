<img src="Geolocation%20EA%20Icon.png" alt="Geolocation EA" width="128">

# Geolocation EA
![platform][platform-Jamf-shield] ![language][language-zshell-shield]

**macOS** extension attribute for use in **Jamf** that reports the city, region, and country code of a Mac computer's public IP address.

---

## Overview

| Extension Attribute | Public IP Lookup | City | Region | Country Code |
|---------------------|------------------|------|--------|--------------|
| [Geolocation EA](Geolocation%20EA.zsh) | ✅ | ✅ | ✅ | ✅ |

---

## Table of Contents

- [What It Does](#what-it-does)
- [Where It Looks](#where-it-looks)
- [How It Works](#how-it-works)
- [Usage](#usage)
- [Notes for Developers](#notes-for-developers)

---

## What It Does

- Finds the public IP address of the Mac computer
- Looks up the location tied to that IP address
- Returns the city, region, and country code as one value
- Stores the value in Jamf as the extension attribute result

---

## Where It Looks

**Endpoints:**
```
https://api.ipify.org
http://ip-api.com/xml/<public ip>
```

---

## How It Works

1. **Get the public IP**
   - Asks `api.ipify.org` for the public IP address, 10 second timeout

2. **Look up the location**
   - Sends the IP to `ip-api.com` and gets the location back as XML, 10 second timeout

3. **Pull out the values**
   - Uses `grep` and `sed` to grab the city, region name, and country code and strip the XML tags

4. **Return the result**
   - Builds the result as `City, Region - CountryCode` and echoes it in `<result>` tags for Jamf

   Example:
   ```
   <result>Cupertino, California - US</result>
   ```

---

## Usage

Intended to be deployed as a Jamf extension attribute:

- Runs as root during Jamf inventory collection
- Runs on every inventory update for all managed Mac computers
- Requires internet access to reach `api.ipify.org` and `ip-api.com`

---

## Notes for Developers

- The free tier of `ip-api.com` is HTTP only and limited to 45 requests per minute per IP address
- If either lookup fails or times out, the result will be an empty `,  - `
- Location comes from the public IP, so a VPN or proxy will report the VPN or proxy location
- Variables are lowercase snake_case and all binaries use full paths

[platform-Jamf-shield]: https://img.shields.io/badge/platform-Jamf-blue
[language-zshell-shield]: https://img.shields.io/badge/language-zshell-green
