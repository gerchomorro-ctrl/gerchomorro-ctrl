# Project Zomboid Server Setup

This repository contains a complete setup for running a Project Zomboid server for non-steam clients using Netbird for port forwarding.

## Quick Start

### Prerequisites

1. **Netbird installed** - Install Netbird from [netbird.io](https://netbird.io/) or via Chocolatey:
   ```bash
   choco install netbird
   ```

2. **Java Runtime Environment** - The server includes JRE64, but ensure it's working properly.

### Starting the Server

1. **Run the server script:**
   ```bash
   ProjectZomboidServer.bat
   ```

2. **The script will:**
   - Automatically connect to Netbird
   - Wait for stable connection
   - Start the Project Zomboid server on port 16261
   - Provide connection information

### Connecting to the Server

1. **Get your Netbird IP address:**
   - Open Netbird client
   - Note your assigned IP address

2. **Connect from Project Zomboid:**
   - Launch Project Zomboid (non-steam version)
   - Go to Multiplayer → Connect to Server
   - Enter: `your-netbird-ip:16261`
   - Click Connect

## Server Configuration

### Server Options (ServerOptions.ini)

Key settings configured:
- **Server Name:** SteamGG Project Zomboid Server
- **Port:** 16261 (default Project Zomboid port)
- **Max Players:** 16
- **Co-op Enabled:** Yes
- **Game Mode:** Survivor
- **Difficulty:** Normal

### Netbird Integration

The server automatically:
- Installs Netbird service if needed
- Connects to Netbird network
- Waits for stable connection before starting server
- Disconnects Netbird when server stops

## Troubleshooting

### Server Won't Start
- Ensure Netbird is installed and working
- Check that port 16261 is not blocked by firewall
- Verify Java is working properly

### Players Can't Connect
- Ensure all players are on the same Netbird network
- Check that Netbird IP addresses are correct
- Verify port 16261 is accessible through Netbird

### Netbird Connection Issues
- Restart Netbird service: `netbird down` then `netbird up`
- Check Netbird client status
- Ensure you're connected to the correct Netbird network

## Server Management

### Admin Commands
- **Admin Password:** `admin123` (change this in ServerOptions.ini)
- Use `/admin` command in-game to access admin features

### Server Files
- **Server Options:** `ServerOptions.ini`
- **Server Script:** `ProjectZomboidServer.bat`
- **Git Ignore:** `.gitignore` (excludes large game files)

## Version Information
- **Project Zomboid Version:** 42.13.1
- **Server Type:** Non-Steam Cooperative
- **Port:** 16261

## Support

For issues with this setup:
1. Check the troubleshooting section above
2. Ensure all prerequisites are met
3. Verify Netbird connectivity
4. Check server logs for specific error messages

## Notes

- This setup is optimized for cooperative play with non-steam clients
- Netbird provides stable peer-to-peer connectivity without traditional port forwarding
- The server automatically handles Netbird connection management
- Game files are excluded from git to keep repository size manageable