# Issue 1: Netbird IP Configuration - Server Public Visibility

## 🎯 Objective
Configure Project Zomboid server to use Netbird VPN IP (100.87.192.191) for public server visibility and connectivity.

## 📋 Analysis and Findings

### 🔍 Current Configuration Analysis

#### **ProjectZomboidServer.bat**
✅ **Netbird Integration Present**: 
- Netbird service is already installed and started
- Connection established before server startup
- Proper timeout (10 seconds) for connection establishment
- Server stops Netbird connection when shutting down

#### **ServerOptions.ini**
✅ **Public Server Configuration**:
- ServerName: "SteamGG Project Zomboid Server"
- DefaultPort: 16261 (configured)
- UPnPEnabled: false (good for VPN setup)
- AllowCoop: true (enables non-Steam client connectivity)
- MaxPlayers: 16 (appropriate for public server)

### 🎯 **Key Discovery: IP Configuration**

**Current Issue**: The server is configured to use the default IP assignment, which typically assigns a local IP (like 200.0.x.x) that doesn't work with Netbird VPN.

**Solution Required**: Modify server configuration to explicitly use Netbird IP: **100.87.192.191**

### 🚨 **Critical Configuration Points**

1. **Server IP Binding**: Need to ensure server binds to Netbird interface
2. **Public Server Listing**: Server must register with Netbird IP for public visibility
3. **Client Connection**: Non-Steam clients must connect using Netbird IP

## 📝 Implementation Plan

### **Phase 1: Modify Server Configuration**

#### **Changes to ProjectZomboidServer.bat**:
```bash
# Add explicit IP binding to Netbird interface
".\jre64\bin\java.exe" -XX:+UseZGC -XX:-CreateCoredumpOnCrash -XX:-OmitStackTraceInFastThrow -Xmx3072m -XX:+UseZGC -Djava.library.path=./natives/;./natives/win64/;./ -cp %PZ_CLASSPATH% zombie.network.GameServer -BindAddress 100.87.192.191
```

#### **Changes to ServerOptions.ini**:
```ini
# Add explicit IP configuration
BindAddress=100.87.192.191
PublicIP=100.87.192.191
```

### **Phase 2: Network Interface Verification**

#### **Netbird Interface Check**:
- Verify Netbird interface is active before server startup
- Add connection status verification
- Implement fallback if Netbird connection fails

### **Phase 3: Testing and Validation**

#### **Test Scenarios**:
1. **Server Startup**: Verify server binds to Netbird IP
2. **Public Listing**: Check if server appears in public server lists
3. **Client Connection**: Test connection from non-Steam clients
4. **Netbird Stability**: Monitor connection stability during gameplay

## 🚨 **Critical Requirements**

### **Must Maintain**:
- ✅ Netbird connection before server startup
- ✅ Proper timeout for VPN connection establishment
- ✅ Graceful shutdown with Netbird disconnection
- ✅ No changes to Steam integration or license validation

### **Must Implement**:
- ✅ Explicit IP binding to 100.87.192.191
- ✅ Public server registration with Netbird IP
- ✅ Non-Steam client connectivity
- ✅ Server visibility in public server lists

## 📊 **Expected Results**

### **After Implementation**:
1. **Server binds to Netbird IP**: 100.87.192.191
2. **Public server visibility**: Server appears in public server lists
3. **Non-Steam client access**: Clients can connect using Netbird IP
4. **Stable VPN connection**: Netbird maintains stable connection during gameplay

### **Success Criteria**:
- ✅ Server starts successfully with Netbird IP
- ✅ Server appears in public server browser
- ✅ Non-Steam clients can connect and play
- ✅ No Steam license validation issues
- ✅ Stable connection throughout gameplay session

## 🔧 **Technical Implementation**

### **Files to Modify**:
1. **ProjectZomboidServer.bat** - Add IP binding parameter
2. **ServerOptions.ini** - Add explicit IP configuration
3. **Connection verification** - Enhanced Netbird status checking

### **Risk Assessment**:
- **Low Risk**: Changes are minimal and focused
- **Reversible**: Easy to revert if issues occur
- **Testable**: Can be tested incrementally

## 🎯 **Next Steps**

1. **Create feature branch**: `feature/issue-1-netbird-ip-configuration`
2. **Implement IP binding changes**
3. **Test server startup and connectivity**
4. **Validate public server visibility**
5. **Document final configuration**

---

**Status**: Ready for implementation
**Priority**: High (Critical for public server functionality)
**Estimated Time**: 30 minutes
**Risk Level**: Low