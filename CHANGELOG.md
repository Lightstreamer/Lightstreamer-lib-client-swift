# SDK for Swift Clients CHANGELOG

## 7.0.0-alpha.1 (unreleased)
*Compatible with Lightstreamer Server since 8.0.0-alpha1.*<br>
*Compatible with iOS 13+.*<br>
*Compatible with macOS 10.15+.*<br>
*Compatible with watchOS 6+.*<br>
*Compatible with tvOS 13+.*<br>
*Not compatible with code developed for the previous version.*<br>
*Requires a Metadata Adapter based on the v9+ Java In-Process Adapter SDK. A pre-v9 Metadata Adapter requires `support_LiteralBased_subscriptions` to be enabled for that adapter (see compatibility notes below).*<br>
*Released on ...*

**Changed (breaking):** Removed Item Group and Field Schema support, including the `itemGroup` and `fieldSchema` properties from `Subscription` and `MPNSubscription`, and the `commandSecondLevelFieldSchema` property from `Subscription`. Migrate to explicit lists through the initializers or the `items`, `fields`, and `commandSecondLevelFields` properties. Item and field lists must be configured before subscribing or activating MPN subscriptions; constructing an initially unconfigured subscription remains supported.

**New:** Ordinary subscriptions accept any non-empty item or field name, including COMMAND second-level fields and item names derived from COMMAND keys. MPN item and field names must be non-empty and cannot contain a literal space (U+0020); other whitespace, numeric-only names, reserved characters, and Unicode remain allowed.

**New:** Added Data Adapter and Metadata Adapter health notifications through `ClientDelegate.client(_:didChangeDataAdapterState:forDataAdapter:)` and `ClientDelegate.client(_:didChangeMetadataAdapterState:)`. Update delegate implementations to handle the new callbacks.

**New:** Added support for `STALE` and `RESUME` item notifications through `SubscriptionDelegate.subscription(_:didBecomeStaleForItemName:itemPos:)` and `SubscriptionDelegate.subscription(_:didResumeForItemName:itemPos:)`.

**Changed (breaking):** Replaced the previous loss callback with `SubscriptionDelegate.subscription(_:didLoseUpdates:forItemName:itemPos:isOverflow:)`. `isOverflow` is true for Server buffer overflow (`OV`) and false for Data Adapter loss (`LOST`); `lostUpdates` is -1 when the count is unavailable.

Second-level COMMAND stale, resume, and loss notifications are ignored. Second-level Server overflow continues through the unchanged `SubscriptionDelegate.subscription(_:didLoseUpdates:forCommandSecondLevelItemWithKey:)` callback.

**New:** Added support for session creation error `12`, reported through `ClientDelegate.client(_:didReceiveServerError:withMessage:)` when the Metadata Adapter uses the pre-v9 Java In-Process Adapter SDK and does not support explicit-list subscriptions. The `support_LiteralBased_subscriptions` setting can restore compatibility subject to its documented conditions; this setting applies to the individual Adapter.

**New:** Documented subscription errors reported through `SubscriptionDelegate.subscription(_:didFailWithErrorCode:message:)` with v9+ Data Adapters:

- `6`: The subscription request cannot be evaluated because the Data Adapter is disabled.
- `63`: The Data Adapter refused the subscription.
- `64`: The Data Adapter threw an unchecked exception while managing the subscription request.

**Changed (breaking):** `LightstreamerClient.subscribeMPN(_:)` now takes only the MPN subscription. Remove the `coalescing:` argument from existing calls. Matching MPN subscriptions are always coalesced; there is no replacement for `coalescing: false`.

**New:** Added `MPNSubscriptionDelegate.mpnSubscriptionDidModify(_:)` to report successful MPN subscription modifications. Added `MPNDeviceDelegate.mpnDeviceDidUnsubscribeMultiple(_:)` and `MPNDeviceDelegate.mpnDevice(_:didFailMultipleUnsubscriptionsWithErrorCode:message:)` to report the success or failure of a bulk MPN unsubscription request.


## 6.5.0
*Compatible with Lightstreamer Server since 7.4.0.*<br>
*Compatible with iOS 13+.*<br>
*Compatible with macOS 10.15+.*<br>
*Compatible with watchOS 6+.*<br>
*Compatible with tvOS 13+.*<br>
*Compatible with code developed for the previous version.*<br>
*Released on 2 October 2026.*

**New:** Added `ConnectionOptions.configureNetworking(configuration:)` to configure an isolated, per-client `URLSession` using a `URLSessionConfiguration`. Call it before the first `LightstreamerClient.connect()`; subsequent configuration attempts throw `NetworkingError.sessionAlreadyInitialized`, even after disconnecting. 
    Clients without a custom configuration continue to use the library-wide shared `URLSession`.

**Fixed:** Removed retain cycles involving HTTP and WebSocket task delegates that could prevent transport objects from being deallocated.

**Fixed:** Removed a client retain cycle in reachability callbacks after changing `ConnectionDetails.serverAddress`.

**Fixed:** Connections using `ConnectionDetails.certificatePins` now perform standard TLS trust evaluation, including hostname and certificate-chain validation, before checking the pins. Trust-validation failures and pin mismatches are reported through `ClientDelegate.client(_:didReceiveServerError:withMessage:)` with error code `62` and a descriptive message.


## 6.4.0
*Compatible with Lightstreamer Server since 7.4.0.*<br>
*Compatible with iOS 13+.*<br>
*Compatible with macOS 10.15+.*<br>
*Compatible with watchOS 6+.*<br>
*Compatible with tvOS 13+.*<br>
*Compatible with code developed for the previous version.*<br>
*Released on 12 Mar 2026.*

**New:** Added support for public key pinning through the `ConnectionDetails.certificatePins` property, allowing clients to restrict TLS connections to servers presenting specific certificates.


## 6.3.0
*Compatible with Lightstreamer Server since 7.4.0.*<br>
*Compatible with code developed for the previous version.*<br>
*Released on 21 Jul 2025.*

### 🚀 Major Updates & Breaking Changes
- **Removed** all dependencies on Starscream and Alamofire  
- **WebSocket layer** now uses `URLSessionWebSocketTask` in place of Starscream  
- **HTTP layer** now uses `URLSessionDataTask` in place of Alamofire  
- **Minimum OS versions bumped**  
  - iOS 12 → **iOS 13**  
  - macOS 10.13 → **macOS 10.15**  
  - tvOS 12 → **tvOS 13**  
  - watchOS 5 → **watchOS 6**

### 📦 New Library Flavors
- **LightstreamerClientCompact**  
  - Zero third-party dependencies  
  - Does *not* support subscription fields encoded using JSON Patch
  - If a Lightstreamer server sends an update containing a field encoded using JSON Patch, the library will close the active session and notify the `ClientDelegate.client(_:didReceiveServerError:withMessage:)` method of error 61
  - The `ItemUpdate` methods `valueAsJSONPatchIfAvailable(withFieldName:)` and `valueAsJSONPatchIfAvailable(withFieldPos:)` are no longer available
- **LightstreamerClient** (full)  
  - Retains JSONPatch dependency for full JSON-Patch support  

### 🔧 Distribution
- Both **Compact** and **Full** are available via **Swift Package Manager**  
- **CocoaPods** hosts **only** the Full (`LightstreamerClient`) package 


## 6.2.1
*Compatible with Lightstreamer Server since 7.4.0.*<br>
*Compatible with code developed for the previous version.*<br>
*Released on 25 Feb 2025.*

Changed HTTP `Content-Type` header to use `text/plain` instead of `application/x-www-form-urlencoded`.


## 6.2.0
_Compatible with Lightstreamer Server since 7.4.0._<br>
_May not be compatible with code developed for the previous version._<br>
_Released on 29 Oct 2024._

Changed the references to `ClientDelegate`, `ClientMessageDelegate`, `SubscriptionDelegate`, `MPNDeviceDelegate`, and `MPNSubscriptionDelegate` instances from weak to strong references.

Changed the behavior of the delegate `ClientDelegate.client(_:didChangeProperty:)` to be called whenever the value of a property is changed by the server or by the user through a property setter.

Increased the minimum iOS compatibility to version 12.0.

Fix the signature of the `ConnectionDetails.setPassword` method.

Relaxed the validity constraints on the item and field names. They can now contain characters such as `\r` and `\n`.


## 6.1.1
_Compatible with Lightstreamer Server since 7.4.0._<br>
_Compatible with code developed for the previous version._<br>
_Released on 31 Jan 2024._

Fixed a bug that could prevent the `mpnDeviceDidUpdateSubscriptions` event of `MPNDeviceDelegate` from firing when the `unsubscribeMultipleMPN` method of `LightstreamerClient` was invoked while registering an `MPNDevice`.


## 6.1.0
_Compatible with Lightstreamer Server since 7.4.0._<br>
_May not be compatible with code developed for the previous version._<br>
_Released on 28 Nov 2023._

Added support for visionOS 1.0.

Increased the minimum requirements for the following platforms:

- iOS: from version 10 to 11
- macOS: from version 10.12 to 10.13
- watchOS: from version 3 to 5
- tvOS: from version 10 to 12


## 6.0.1
_Compatible with Lightstreamer Server since 7.4.0._<br>
_Compatible with code developed for the previous version._<br>
_Released on 24 Aug 2023._

Fixed the url-encoding of request parameters that could cause misbehaviors on the Server when the values of some parameters contained the character `+`.


## 6.0.0
_Compatible with Lightstreamer Server since 7.4.0._<br>
_Not compatible with code developed for the previous version._<br>
_Released on 11 Jul 2023._

Added a third argument to the delegate `ClientMessageDelegate.client(_:didProcessMessage:withResponse:)` carrying the response, from the Metadata Adapter of a Lightstreamer Server, to a message sent by the Client through the method `LightstreamerClient.sendMessage`.

Added this check: when a `Subscription` is configured by means of an ItemList or a FieldList, the client checks that the number of items and fields returned by the server coincides with the number of elements in the ItemList and the FieldList, and if the numbers are different, the client deletes the subscription and fires the delegate `SubscriptionDelegate.subscription(_:didFailWithErrorCode:message:)` with the error code 61.


## 5.0.3

_Compatible with Lightstreamer Server since 7.3.2._<br>
_Compatible with code developed for the previous versions._<br>
_Released on 14 Jun 2023._

Fixed the validation check of the setter `items` of the classes `Subscription` and `MPNSubscription` in order to accept item names that start with a digit but contain non-digit characters too.


## 5.0.2

_Compatible with Lightstreamer Server since 7.3.2._<br>
_Compatible with code developed for the previous versions._<br>
_Released on 10 Feb 2023._

Fixed a race condition that in some cases, when two or more LightstreamerClient instances were running concurrently, could have caused a deadlock among the clients.


## 5.0.1

_Compatible with Lightstreamer Server since 7.3.0._<br>
_Compatible with code developed for the previous versions._<br>
_Released on 5 Dec 2022._

<!-- 16/11/2022 -->
Added new error code 70 to `ClientDelegate.client(_:didReceiveServerError:withMessage:)`, to report that an unusable port was configured on the server address; previously, a similar case was treated as a request syntax error.

<!-- 28/11/2022 -->
Fixed the behavior of the listener `MPNDeviceDelegate.mpnDeviceDidUpdateSubscriptions(_)`: now the listener is fired as soon as the MPN device is registered to make available the list of pre-existing MPN subscriptions.

<!-- 29/11/2022 -->
Changed `LightstreamerClient.subscriptions` so that it doesn’t show special items subscribed by the client for internal purposes.


## 5.0.0

_Compatible with Lightstreamer Server since 7.3.0._<br>
_Compatible with code developed for the previous versions._<br>
_Released on 7 Nov 2022._

<!--21/9/2022-->
Improved the "delta delivery" mechanism, by adding the support for value differences, as per the extension introduced in Server version 7.3.0.
Currently two "diff" formats are supported: JSON Patch and TLCP-diff.

<!--21/9/2022-->
Added the getValueAsJSONPatchIfAvailable function in the ItemUpdate class, to take advantage of the new support for JSON Patch differences, which may prove useful in some use cases.
See the Docs for details.


## 5.0.0 beta 4

_Compatible with Lightstreamer Server since 7.2.0._<br>
_Not compatible with code developed for the previous versions._<br>
_Released on 17 Aug 2022._

<!-- 27/6/2022 -->
Don't notify the status CONNECTED:STREAM-SENSING to the client when a Websocket session is established without sending a pre-flight request. 

<!-- 17/6/2022 -->
Fixed a bug in the stream-sensing mechanism which could have caused a useless sending of a forced-rebind request when HTTP streaming was unresponsive.

<!-- 8/8/2022 -->
Published the pod `LightstreamerClient` on CocoaPods.


## 5.0.0 beta 3

_Compatible with Lightstreamer Server since 7.2.0._<br>
_Not compatible with code developed for the previous versions._<br>
_Released on 27 Sept 2021 ._

The behavior of the property getters MPNSubscription.triggerExpression and MPNSubscription.notificationFormat has been changed with respect to version 5.0.0-beta.1. Now they returns the last value requested by the user, while in the previous version they returned the current value used by the Server. 

Two new properties has been added: MPNSubscription.actualTriggerExpression and MPNSubscription.actualNotificationFormat, that return the actual values of the trigger expression and of the notification format as seen by the Server.  


## 5.0.0 beta 2

_Compatible with Lightstreamer Server since 7.2.0._<br>
_Not compatible with code developed for the previous versions._<br>
_Released on 27 Aug 2021 ._

Used a custom DispatchQueue instead of DispatchQueue.main to fire the Client delegates.

Changed the signatures of the following methods in order to ease the porting of the code based on the Client SDK 4.x:

- LightstreamerClient.init
- LightstreamerClient.register
- MPNBuilder.init
- MPNBuilder.badge
- MPNBuilder.contentAvailable
- MPNBuilder.mutableContent
- MPNDevice.init
- MPNSubscription.init
- Subscription.init
- ItemUpdate.value
- ItemUpdate.isValueChanged
- MPNDeviceDelegate.mpnDevice
- MPNSubscriptionDelegate.mpnSubscription
- SubscriptionDelegate.subscription
- ConsoleLogger.init
- ConsoleLoggerProvider.init


## 5.0.0 beta 1

_Compatible with Lightstreamer Server since 7.2.0._<br/>
_Not compatible with code developed for the previous versions (i.e. iOS, macOS, tvOS, and watchOS SDKs); see the full list of changes below._<br/>
_Released on 12 Aug 2021 ._

The Swift Client SDK is meant to replace the existing Client SDKs for all the Apple platforms (iOS, macOS, tvOS and watchOS).
The library is now open source, available on GitHub at the following address:

[https://github.com/Lightstreamer/Lightstreamer-lib-client-swift](https://github.com/Lightstreamer/Lightstreamer-lib-client-swift).

The binaries for the various platforms are no longer provided directly, but should be built from the source code.
See the README for details.
Note that the generated binaries may no longer be interoperable with client applications written in Objective-C.

With respect to the replaced Client SDKs, which were written in Objective-C, the Client API has undergone several changes belonging to the following categories:

1. changes to make the API more Swift-friendly
2. changes to align the API with the other Lightstreamer Client SDKs
3. changes to add new features and to improve the usability.

### Changes to make the API more Swift-friendly

The prefix LS has been removed from the names of all the public types, that is from:

- LSClientDelegate
- LSClientMessageDelegate
- LSConnectionDetails
- LSConnectionOptions
- LSConsoleLogger
- LSConsoleLoggerProvider
- LSItemUpdate
- LSLightstreamerClient
- LSMPNBuilder
- LSMPNDevice
- LSMPNDeviceDelegate
- LSMPNSubscription
- LSMPNSubscriptionDelegate
- LSSubscription
- LSSubscriptionDelegate

> **NB**  
> Only the classes LSLogger and LSLoggerProvider have kept their names, to avoid name clashes with Foundation classes concerning the logging subsystem. 

All methods and property setters that used to raise exceptions to validate their arguments are now guarded by preconditions. To resume, this applies to:

- ConnectionDetails.serverAddress
- ConnectionOptions.contentLength
- ConnectionOptions.firstRetryMaxDelay
- ConnectionOptions.forcedTransport
- ConnectionOptions.idleTimeout
- ConnectionOptions.keepaliveInterval
- ConnectionOptions.requestedMaxBandwidth
- ConnectionOptions.pollingInterval
- ConnectionOptions.reconnectTimeout
- ConnectionOptions.retryDelay
- ConnectionOptions.reverseHeartbeatInterval
- ConnectionOptions.sessionRecoveryTimeout
- ConnectionOptions.stalledTimeout
- ItemUpdate.changedFields
- ItemUpdate.fields
- ItemUpdate.valueWithFieldPos
- ItemUpdate.valueWithFieldName
- ItemUpdate.isValueChangedWithFieldPos
- ItemUpdate.isValueChangedWithFieldName
- LightstreamerClient.init
- LightstreamerClient.connect
- LightstreamerClient.register
- LightstreamerClient.subscribeMPN
- LightstreamerClient.unsubscribeMPN
- LightstreamerClient.unsubscribeMultipleMPN
- LightstreamerClient.MPNSubscriptions
- LightstreamerClient.filterMPNSubscriptions
- LightstreamerClient.findMPNSubscriptions
- LightstreamerClient.resetMPNBadge
- MPNBuilder.init
- MPNDevice.init
- MPNSubscription.init
- MPNSubscription.dataAdapter
- MPNSubscription.fields
- MPNSubscription.fieldSchema
- MPNSubscription.itemGroup
- MPNSubscription.items
- MPNSubscription.notificationFormat
- MPNSubscription.triggerExpression
- MPNSubscription.requestedBufferSize
- MPNSubscription.requestedMaxFrequency
- Subscription.init
- Subscription.commandPosition
- Subscription.commandSecondLevelDataAdapter
- Subscription.commandSecondLevelFields
- Subscription.commandSecondLevelFieldSchema
- Subscription.commandValueWithItemPos
- Subscription.commandValueWithItemName
- Subscription.dataAdapter
- Subscription.fields
- Subscription.fieldSchema
- Subscription.itemGroup
- Subscription.items
- Subscription.keyPosition
- Subscription.requestedBufferSize
- Subscription.requestedMaxFrequency
- Subscription.requestedSnapshot
- Subscription.selector
- Subscription.valueWithItemPos
- Subscription.valueWithItemName

Now exceptions are no longer thrown by library code.
As a consequence, the LightstreamerClient.limitExceptionsUse method has been removed.

The type NSHTTPCookie has been replaced by the type HTTPCookie everywhere, that is in:

- LightstreamerClient.addCookies
- LightstreamerClient.getCookiesForURL

The type NSURL has been replaced by the type URL everywhere, that is in:

- LightstreamerClient.addCookies
- LightstreamerClient.getCookiesForURL

In general, enumeration types have been used in place of unrestricted strings. The following are the enumeration types introduced and the related signature changes:

- TransportSelection is now used for property ConnectionOptions.forcedTransport.
- RequestedMaxBandwidth is now used for property ConnectionOptions.requestedMaxBandwidth.
- RealMaxBandwidth is now used for property ConnectionOptions.realMaxBandwidth.
- ConsoleLogLevel is now used for constants LSConsoleLogLevelDebug, LSConsoleLogLevelInfo, LSConsoleLogLevelWarn, LSConsoleLogLevelError and LSConsoleLogLevelFatal.
- LightstreamerClient.Status is now used for property LightstreamerClient.status and for method ClientDelegate.client(\_:didChangeStatus).
- MPNSubscriptionStatus is now used for methods LightstreamerClient.unsubscribeMultipleMPN and LightstreamerClient.filterMPNSubscriptions.
- MPNDevice.Status is now used for property MPNDevice.status and for method MPNDeviceDelegate.mpnDevice(\_:didChangeStatus:timestamp:).
- MPNSubscription.Mode is now used for property MPNSubscription.mode and for constructor of MPNSubscription.
- MPNSubscription.RequestedBufferSize is now used for property MPNSubscription.requestedBufferSize.
- MPNSubscription.RequestedMaxFrequency is now used for property MPNSubscription.requestedMaxFrequency.
- MPNSubscription.Status is now used for property MPNSubscription.status and for method MPNSubscriptionDelegate.mpnSubscription(\_:didChangeStatus:timestamp).
- Subscription.Mode is now used for in the property Subscription.mode and for constructor of Subscription.
- Subscription.RequestedBufferSize is now used for property Subscription.requestedBufferSize.
- Subscription.RequestedMaxFrequency is now used for property Subscription.requestedMaxFrequency.
- Subscription.RequestedSnapshot is now used for property Subscription.requestedSnapshot.
- RealMaxFrequency is now used for method SubscriptionDelegate.subscription(\_:didReceiveRealFrequency:).

### Alignment with the other Lightstreamer Client SDKs

The connectTimeout and currentConnectTimeout properties of the ConnectionOptions class, which were deprecated, have been removed.

The maxConcurrentSessionsPerServer and maxConcurrentSessionsPerServerExceededPolicy properties of the ConnectionOptions class, have been removed.
It is now an application responsibility to prevent the opening of too many sessions in case the client environment is not able to keep too many TCP connections concurrently open.
Note that as long as the system limit is exceeded some TCP connection may become mute.

The client(\_:willSendRequestForAuthenticationChallenge:) callback in ClientDelegate has been removed.
It was available to accept self-signed certificates upon TLS connections, for testing purpose.
Currently, this facility is not provided.

The type NSTimeInterval has been replaced by the type Millis everywhere, that is in:

- ConnectionOptions.firstRetryMaxDelay
- ConnectionOptions.idleTimeout
- ConnectionOptions.keepaliveInterval
- ConnectionOptions.pollingInterval
- ConnectionOptions.reconnectTimeout
- ConnectionOptions.retryDelay
- ConnectionOptions.reverseHeartbeatInterval
- ConnectionOptions.sessionRecoveryTimeout
- ConnectionOptions.stalledTimeout
- LightstreamerClient.sendMessage

> **⚠ WARNING**  
> An important consequence of this change is that arguments that represent a time interval are now expressed in milliseconds instead of seconds.

The type NSDate has been replaced by the type Int64, representing a server-side timestamp, everywhere, that is in:

- MPNDevice.statusTimestamp
- MPNDeviceDelegate.mpnDevice(\_:didChangeStatus:timestamp)
- MPNSubscription.statusTimestamp
- MPNSubscriptionDelegate.mpnSubscription(\_:didChangeStatus:timestamp)

### New features

Fully revised and improved the session establishment process and the Stream-Sense algorithm. Now a websocket connection will be tried immediately, without a pre-flight http request; only if websockets turn out to be not supported by the browser/environment will http streaming be tried.
This should significantly reduce the average session establishment time in most scenarios.
The possible cases of wrong diagnosis of websocket unavailability and unnecessary resort to http streaming should also be reduced.
A noticeable consequence of the change is that, when a Load Balancer is in place and a "control link address" is configured on the Server, most of the streaming activity will now be expected on sockets opened towards the balancer endpoint, whereas, before, the whole streaming activity flowed on sockets opened towards the control link address.

As a consequence of the new Stream-Sense algorithm, the "earlyWSOpenEnabled" property of the ConnectionOptions class has been removed.

### Other API changes

The behavior of the property setters MPNSubscription.triggerExpression and MPNSubscription.notificationFormat has been partially changed. When they are called while an MPNSubscription is "active", a request is sent to the Server in order to change the corresponding parameter. If the request has success, the method `MPNSubscriptionDelegate.mpnSubscription(_:didChangeProperty:)` will eventually be called. In case of error, the new method `MPNSubscriptionDelegate.mpnSubscription(_:didFailModificationWithErrorCode:message:property:)` will be called instead.
The behavior of the property getters MPNSubscription.triggerExpression and MPNSubscription.notificationFormat has been partially changed as well. If they are called when an MPNSubscription is "inactive", they return the value requested by the user; but if they are called when a MPNSubscription is "active", they return the real value sent by the Server or `nil` if the value is not available.

The behavior of the constructor `MPNSubscription.init(_ mpnSubscription: MPNSubscription)` has been partially changed. It still creates an MPNSubscription object copying all the properties from the specified MPN subscription, but it doesn't copy the property subscriptionId anymore. As a consequence, when the object is supplied to `LightstreamerClient.subscribeMPN(_:coalescing:)` in order to bring it to "active" state, the client creates a new MPN subscription on the Server. Previously any property changed would have replaced the corresponding value of the MPN subscription with the same subscription ID on the server.
