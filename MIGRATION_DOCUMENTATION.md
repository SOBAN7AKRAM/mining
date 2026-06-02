# Miningcore Migration Documentation (.NET 8)

## 1. Overview
This document contains a comprehensive inventory of all architectural elements in the Miningcore repository.


# Directory: src/Miningcore

## Root

### File: AutoMapperProfile.cs
- **AutoMapperProfile** (Class)
  - Namespace: `Miningcore`

### File: AutofacMetadata.cs
- **CoinFamilyAttribute** (Class)
  - Namespace: `Miningcore`
  - Properties: SupportedFamilies
- **IdentifierAttribute** (Class)
  - Namespace: `Miningcore`
  - Properties: Name

### File: AutofacModule.cs
- **AutofacModule** (Class)
  - Namespace: `Miningcore`
  - Methods:
    - `Load(ContainerBuilder builder)`

### File: Program.cs
- **Program** (Class)
  - Namespace: `Miningcore`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`
    - `Main(string[] args)`

## Contracts

### File: Contract.cs
- **Contract** (Class)
  - Namespace: `Miningcore.Contracts`
  - Methods:
    - `RequiresNonNull(object parameter, [CallerArgumentExpression("parameter")`

## Util

### File: ActionUtils.cs
- **ActionUtils** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `Guard(Action func, Action<Exception> errorHandler = null)`
    - `Guard(Func<Task> func, Action<Exception> errorHandler = null)`
    - `Guard(Task task, Action<Exception> errorHandler = null)`

### File: BigRational.cs
- **BigRational** (Struct)
  - Namespace: `Miningcore.Util`
  - Properties: Denominator, MinusOne, One, Zero
  - Methods:
    - `Abs(BigRational r)`
    - `Add(BigRational x, BigRational y)`
    - `BigInteger(BigRational value)`
    - `BigRational(BigInteger value)`
    - `BigRational(byte value)`
    - `BigRational(decimal value)`
    - `BigRational(double value)`
    - `BigRational(float value)`
    - `BigRational(int value)`
    - `BigRational(long value)`
    - `BigRational(sbyte value)`
    - `BigRational(short value)`
    - `BigRational(uint value)`
    - `BigRational(ulong value)`
    - `BigRational(ushort value)`
    - `Compare(BigRational r1, BigRational r2)`
    - `CompareTo(BigRational other)`
    - `DivRem(BigRational dividend, BigRational divisor, out BigRational remainder)`
    - `Divide(BigRational dividend, BigRational divisor)`
    - `Equals(BigRational other)`
    - `Equals(object obj)`
    - `GetFractionPart()`
    - `GetHashCode()`
    - `GetWholePart()`
    - `Invert(BigRational r)`
    - `LeastCommonDenominator(BigRational x, BigRational y)`
    - `Multiply(BigRational x, BigRational y)`
    - `Negate(BigRational r)`
    - `Pow(BigRational baseValue, BigInteger exponent)`
    - `Remainder(BigRational dividend, BigRational divisor)`
    - `Subtract(BigRational x, BigRational y)`
    - `ToString()`
    - `byte(BigRational value)`
    - `decimal(BigRational value)`
    - `double(BigRational value)`
    - `float(BigRational value)`
    - `int(BigRational value)`
    - `long(BigRational value)`
    - `sbyte(BigRational value)`
    - `short(BigRational value)`
    - `uint(BigRational value)`
    - `ulong(BigRational value)`
    - `ushort(BigRational value)`
- **DoubleUlong** (Struct)
  - Namespace: `Miningcore.Util`
- **DecimalUInt32** (Struct)
  - Namespace: `Miningcore.Util`

### File: CorrelationIdGenerator.cs
- **CorrelationIdGenerator** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `GetNextId()`

### File: FormatUtil.cs
- **FormatUtil** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `FormatCapacity(double hashrate)`
    - `FormatHashrate(double hashrate)`
    - `FormatQuantity(double value)`

### File: IPUtils.cs
- **IPUtils** (Class)
  - Namespace: `Miningcore.Util`

### File: LogUtil.cs
- **LogUtil** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `DotTerminate(string msg)`
    - `GetPoolScopedLogger(Type type, PoolConfig poolConfig)`
    - `GetPoolScopedLogger(Type type, string poolId)`

### File: ScheduledSubject.cs
- **ScheduledSubject** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `Dispose()`
    - `OnCompleted()`
    - `OnError(Exception error)`
    - `OnNext(T value)`
    - `Subscribe(IObserver<T> observer)`

### File: StaticRandom.cs
- **StaticRandom** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `Next()`
    - `Next(int n)`

### File: TimingUtils.cs
- **TimingUtils** (Class)
  - Namespace: `Miningcore.Util`
  - Methods:
    - `Timed(Action action, Action<TimeSpan> elapsedHandler)`
    - `Timed(Func<Task> action, Action<TimeSpan> elapsedHandler)`

## Payments

### File: Abstractions.cs
- **IPayoutHandler** (Interface)
  - Namespace: `Miningcore.Payments`
- **IPayoutScheme** (Interface)
  - Namespace: `Miningcore.Payments`

### File: PayoutConstants.cs
- **PayoutConstants** (Class)
  - Namespace: `Miningcore.Payments`

### File: PayoutHandlerBase.cs
- **PayoutHandlerBase** (Class)
  - Namespace: `Miningcore.Payments`
  - Properties: LogCategory
  - Methods:
    - `AdjustShareDifficulty(double difficulty)`
    - `BuildFaultHandlingPolicy()`
    - `FormatAmount(decimal amount)`
    - `NotifyPayoutFailure(string poolId, Balance[] balances, string error, Exception ex)`
    - `NotifyPayoutSuccess(string poolId, Balance[] balances, string[] txHashes, decimal? txFee)`
    - `OnRetry(Exception ex, TimeSpan timeSpan, int retry, object context)`
    - `PersistPaymentsAsync(Balance[] balances, string transactionConfirmation)`
    - `PersistPaymentsAsync(Dictionary<Balance, string> balances)`
    - `UpdateBlockRewardBalancesAsync(IDbConnection con, IDbTransaction tx, IMiningPool pool, Block block, CancellationToken ct)`

### File: PayoutManager.cs
- **PayoutManager** (Class)
  - Namespace: `Miningcore.Payments`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`

## Payments / PaymentSchemes

### File: PPLNSPaymentScheme.cs
- **PPLNSPaymentScheme** (Class)
  - Namespace: `Miningcore.Payments.PaymentSchemes`
  - Properties: Factor
- **Config** (Class)
  - Namespace: `Miningcore.Payments.PaymentSchemes`
  - Properties: Factor

### File: PROPPaymentScheme.cs
- **PROPPaymentScheme** (Class)
  - Namespace: `Miningcore.Payments.PaymentSchemes`
  - Properties: Factor
- **Config** (Class)
  - Namespace: `Miningcore.Payments.PaymentSchemes`
  - Properties: Factor

### File: SOLOPaymentScheme.cs
- **SOLOPaymentScheme** (Class)
  - Namespace: `Miningcore.Payments.PaymentSchemes`

## Extensions

### File: ArrayExtensions.cs
- **ArrayExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `PadFront(this byte[] bytes, byte padValue, int desiredLength)`
    - `ReverseByteOrder(this byte[] bytes)`
    - `ToBigInteger(this Span<byte> value)`
    - `ToByteArrayBase64(this string value)`
    - `ToHexString(this IEnumerable<byte> byteArray)`
    - `ToHexString(this Span<byte> value, bool withPrefix = false)`
    - `ToHexString(this Span<byte> value, int? off, int? len, bool withPrefix = false)`
    - `ToHexString(this byte[] value, bool withPrefix = false)`

### File: ConnectionFactoryExtensions.cs
- **ConnectionFactoryExtensions** (Class)
  - Namespace: `Miningcore.Extensions`

### File: DateExtensions.cs
- **DateExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `ToUnixSeconds(this DateTime dt)`
    - `ToUnixSeconds(this DateTimeOffset dto)`

### File: DictionaryExtensions.cs
- **DictionaryExtensions** (Class)
  - Namespace: `Miningcore.Extensions`

### File: HttpContextExtensions.cs
- **HttpContextExtensions** (Class)
  - Namespace: `Miningcore.Extensions`

### File: IpAddressExtensions.cs
- **IpAddressExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `CensorOrReturn(this IPAddress address, bool censor)`
    - `IsEqual(this IPAddress address, IPAddress other)`

### File: MessageBusExtensions.cs
- **MessageBusExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `NotifyBlockConfirmationProgress(this IMessageBus messageBus, string poolId, Block block, CoinTemplate coin)`
    - `NotifyBlockFound(this IMessageBus messageBus, string poolId, Block block, CoinTemplate coin)`
    - `NotifyBlockUnlocked(this IMessageBus messageBus, string poolId, Block block, CoinTemplate coin)`
    - `NotifyChainHeight(this IMessageBus messageBus, string poolId, ulong height, CoinTemplate coin)`
    - `NotifyHashrateUpdated(this IMessageBus messageBus, string poolId, double hashrate, string miner = null, string worker = null)`
    - `NotifyPoolStatus(this IMessageBus messageBus, IMiningPool pool, PoolStatus status)`

### File: NumberExtensions.cs
- **NumberExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `ReverseByteOrder(this uint value)`
    - `ToBigEndian(this uint value)`
    - `ToLittleEndian(this uint value)`

### File: ObservableExtensions.cs
- **ObservableExtensions** (Class)
  - Namespace: `Miningcore.Extensions`

### File: PipelineExtensions.cs
- **PipelineExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `ToSpan(this ReadOnlySequence<byte> buffer)`

### File: SerializationExtensions.cs
- **SerializationExtensions** (Class)
  - Namespace: `Miningcore.Extensions`

### File: StringExtensions.cs
- **StringExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `AsString(this ReadOnlySequence<byte> line, Encoding encoding)`
    - `Capitalize(this string str)`
    - `HexToByteArray(this string str)`
    - `HexToReverseByteArray(this string str)`
    - `StripHexPrefix(this string value)`
    - `ToLowerCamelCase(this string str)`
    - `ToStringHex8(this int value)`
    - `ToStringHex8(this uint value)`
    - `ToStringHexWithPrefix(this int value)`
    - `ToStringHexWithPrefix(this long value)`
    - `ToStringHexWithPrefix(this uint value)`
    - `ToStringHexWithPrefix(this ulong value)`

### File: WebSocketExtensions.cs
- **WebSocketExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `SendAsync(this WebSocket socket, string msg, CancellationToken ct)`

### File: ZmqExtensions.cs
- **ZmqExtensions** (Class)
  - Namespace: `Miningcore.Extensions`
  - Methods:
    - `LogMonitorEvent(ILogger logger, ZMonitorEventArgs e)`
    - `MonitorAsObservable(this ZSocket socket)`
    - `SetupCurveTlsClient(this ZSocket socket, string keyPlain, ILogger logger)`
    - `SetupCurveTlsServer(this ZSocket socket, string keyPlain, ILogger logger)`

## Banning

### File: Abstractions.cs
- **IBanManager** (Interface)
  - Namespace: `Miningcore.Banning`

### File: IntegratedBanManager.cs
- **IntegratedBanManager** (Class)
  - Namespace: `Miningcore.Banning`
  - Methods:
    - `Ban(IPAddress address, TimeSpan duration)`
    - `IsBanned(IPAddress address)`

## VarDiff

### File: VarDiffContext.cs
- **VarDiffContext** (Class)
  - Namespace: `Miningcore.VarDiff`
  - Properties: Config, Created, LastRetarget, TimeBuffer

### File: VarDiffManager.cs
- **VarDiffManager** (Class)
  - Namespace: `Miningcore.VarDiff`

## Rest

### File: SimpleRestClient.cs
- **SimpleRestClient** (Class)
  - Namespace: `Miningcore.Rest`
  - Properties: Content, Response
  - Methods:
    - `BuildRequestUri(string path, IEnumerable<KeyValuePair<string, string>> queryParams = null)`
    - `Dispose()`
- **ResponseContent** (Class)
  - Namespace: `Miningcore.Rest`
  - Properties: Content, Response
  - Methods:
    - `Dispose()`

## JsonRpc

### File: JsonRpcRequest.cs
- **JsonRpcRequest** (Class)
  - Namespace: `Miningcore.JsonRpc`
- **JsonRpcRequest** (Class)
  - Namespace: `Miningcore.JsonRpc`
  - Properties: Extra, Id, Method, Params

### File: JsonRpcResponse.cs
- **JsonRpcResponse** (Class)
  - Namespace: `Miningcore.JsonRpc`
- **JsonRpcResponse** (Class)
  - Namespace: `Miningcore.JsonRpc`
  - Properties: Error, Extra, Id, Result

## Serialization

### File: HexToIntegralTypeJsonConverter.cs
- **HexToIntegralTypeJsonConverter** (Class)
  - Namespace: `Miningcore.Serialization`
  - Methods:
    - `CanConvert(Type objectType)`
    - `ReadJson(JsonReader reader, Type objectType, object existingValue, JsonSerializer serializer)`
    - `WriteJson(JsonWriter writer, object value, JsonSerializer serializer)`

## Api

### File: ApiException.cs
- **ApiException** (Class)
  - Namespace: `Miningcore.Api`

### File: NSwagDocumentProcessor.cs
- **NSwagDocumentProcessor** (Class)
  - Namespace: `Miningcore.Api`
  - Methods:
    - `Process(DocumentProcessorContext context)`

## Api / WebSocketNotifications

### File: NotificationType.cs
- **WsNotificationType** (Enum)
  - Namespace: `Miningcore.Api.WebSocketNotifications`

### File: WebSocketNotificationsRelay.cs
- **WebSocketNotificationsRelay** (Class)
  - Namespace: `Miningcore.Api`
  - Methods:
    - `OnConnected(WebSocket socket)`

## Api / Controllers

### File: AdminApiController.cs
- **AdminApiController** (Class)
  - Namespace: `Miningcore.Api.Controllers`
  - Methods:
    - `ForceGc()`
    - `GetGcStats()`
    - `GetMinerBalanceAsync(string poolId, string address)`
    - `GetMinerSettingsAsync(string poolId, string address)`

### File: ApiControllerBase.cs
- **ApiControllerBase** (Class)
  - Namespace: `Miningcore.Api.Controllers`
  - Methods:
    - `GetPool(string poolId)`
    - `GetPoolNoThrow(string poolId)`

### File: ClusterApiController.cs
- **ClusterApiController** (Class)
  - Namespace: `Miningcore.Api.Controllers`

### File: PoolApiController.cs
- **PoolApiController** (Class)
  - Namespace: `Miningcore.Api.Controllers`
  - Methods:
    - `Get(CancellationToken ct, [FromQuery] uint topMinersRange = 24)`
    - `GetHealthCheck()`
    - `GetHelp()`
    - `GetMinerSettingsAsync(string poolId, string address)`
    - `GetPoolInfoAsync(string poolId, CancellationToken ct, [FromQuery] uint topMinersRange = 24)`

## Api / Extensions

### File: MiningPoolExtensions.cs
- **MiningPoolExtensions** (Class)
  - Namespace: `Miningcore.Api.Extensions`
  - Methods:
    - `ToPoolInfo(this PoolConfig poolConfig, IMapper mapper, Persistence.Model.PoolStats stats, IMiningPool pool)`

## Api / Middlewares

### File: ApiExceptionHandlingMiddleware.cs
- **ApiExceptionHandlingMiddleware** (Class)
  - Namespace: `Miningcore.Api.Middlewares`
  - Methods:
    - `InvokeAsync(HttpContext context)`

### File: ApiRequestMetricsMiddleware.cs
- **ApiRequestMetricsMiddleware** (Class)
  - Namespace: `Miningcore.Api.Middlewares`
  - Methods:
    - `Invoke(HttpContext context)`

### File: IPAccessWhitelistMiddleware.cs
- **IPAccessWhitelistMiddleware** (Class)
  - Namespace: `Miningcore.Api.Middlewares`
  - Methods:
    - `Invoke(HttpContext context)`

## Api / Responses

### File: GetAdminStatsResponse.cs
- **AdminGcStats** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: GcGen0, GcGen1, GcGen2, MaxFullGcDuration, MemAllocated

### File: GetBalanceChangesResponse.cs
- **BalanceChange** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Address, Amount, Created, PoolId, Usage

### File: GetBlocksResponse.cs
- **Block** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: BlockHeight, ConfirmationProgress, Created, Hash, InfoLink, Miner, NetworkDifficulty, PoolId, Reward, Source, Status, TransactionConfirmationData, Type

### File: GetMinerSettingsResponse.cs
- **MinerSettings** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: PaymentThreshold

### File: GetMinerStatsResponse.cs
- **MinerPerformanceStats** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Hashrate, Miner, SharesPerSecond
- **WorkerPerformanceStats** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Hashrate, SharesPerSecond
- **WorkerPerformanceStatsContainer** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Created, Workers
- **MinerStats** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: LastPaymentLink, PendingBalance, PendingShares, Performance, PerformanceSamples, TodayPaid, TotalPaid

### File: GetPaymentsResponse.cs
- **Payment** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Address, AddressInfoLink, Amount, Coin, Created, TransactionConfirmationData, TransactionInfoLink

### File: GetPoolResponse.cs
- **GetPoolResponse** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Pool

### File: GetPoolStatsResponse.cs
- **AggregatedPoolStats** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: ConnectedMiners, Created, NetworkDifficulty, NetworkHashrate, PoolHashrate, ValidSharesPerSecond
- **GetPoolStatsResponse** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Stats

### File: GetPoolsResponse.cs
- **ApiCoinConfig** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Algorithm, CanonicalName, Discord, Family, Market, Name, Symbol, Telegram, Twitter, Type, Website
- **ApiPoolPaymentProcessingConfig** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Enabled, Extra, MinimumPayment, PayoutScheme, PayoutSchemeConfig
- **PoolInfo** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Address, AddressInfoLink, BlockRefreshInterval, ClientConnectionTimeout, Coin, Id, JobRebroadcastTimeout, NetworkStats, PaymentProcessing, PoolEffort, PoolFeePercent, PoolStats, Ports, ShareBasedBanning, TopMiners, TotalBlocks, TotalPaid
- **GetPoolsResponse** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Pools

### File: PagedResultResponse.cs
- **PagedResultResponse** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: PageCount

### File: ResultResponse.cs
- **ResultResponse** (Class)
  - Namespace: `Miningcore.Api.Responses`
  - Properties: Result, Success

## Api / Requests

### File: UpdateMinerSettingsRequest.cs
- **UpdateMinerSettingsRequest** (Class)
  - Namespace: `Miningcore.Api.Requests`
  - Properties: IpAddress, Settings

## Configuration

### File: ClusterConfig.cs
- **CoinFamily** (Enum)
  - Namespace: `Miningcore.Configuration`
- **CoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: CanonicalName, Discord, ExplorerAccountLink, ExplorerBlockLink, ExplorerBlockLinks, ExplorerTxLink, Extra, Family, Market, Name, Symbol, Telegram, Twitter, Website
- **BitcoinSubfamily** (Enum)
  - Namespace: `Miningcore.Configuration`
- **BitcoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: BlockHasher, BlockSerializer, BlockTemplateRpcExtraParams, CoinbaseHasher, CoinbaseIgnoreAuxFlags, CoinbaseTxComment, CoinbaseTxVersion, Extra, HasBrokenSendMany, HasFounderFee, HasMasterNodes, HasMinerFund, HasPayee, HeaderHasher, IsPseudoPoS, Networks, PoSBlockHasher, ShareMultiplier, Subfamily
- **BitcoinNetworkParams** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Extra
- **EquihashSubfamily** (Enum)
  - Namespace: `Miningcore.Configuration`
- **EquihashCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: CoinbaseTxNetwork, Diff1, FoundersRewardAddresses, FoundersRewardSubsidyHalvingInterval, FoundersRewardSubsidySlowStartInterval, Networks, PayFoundersReward, PayFundingStream, PercentFoundersReward, PercentTreasuryReward, SolutionPreambleSize, SolutionSize, Solver, Subfamily, TreasuryRewardAddressChangeInterval, TreasuryRewardAddresses, TreasuryRewardStartBlockHeight, UseBitcoinPayoutHandler, UsesZCashAddressFormat, percentSecureNodesReward, percentSuperNodesReward, vOuts, vPercentFoundersReward, vPercentTreasuryReward, vSecureNodesRewardAddress, vSuperNodesRewardAddress, vTreasuryRewardAddress
- **EquihashNetworkParams** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: CoinbaseTxNetwork, Diff1, FoundersRewardAddresses, FoundersRewardSubsidyHalvingInterval, FoundersRewardSubsidySlowStartInterval, PayFoundersReward, PayFundingStream, PercentFoundersReward, PercentTreasuryReward, SolutionPreambleSize, SolutionSize, Solver, TreasuryRewardAddressChangeInterval, TreasuryRewardAddresses, TreasuryRewardStartBlockHeight, percentSecureNodesReward, percentSuperNodesReward, vOuts, vPercentFoundersReward, vPercentTreasuryReward, vSecureNodesRewardAddress, vSuperNodesRewardAddress, vTreasuryRewardAddress
- **CryptonoteSubfamily** (Enum)
  - Namespace: `Miningcore.Configuration`
- **CryptonightHashType** (Enum)
  - Namespace: `Miningcore.Configuration`
- **CryptonoteCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: AddressPrefix, AddressPrefixIntegrated, AddressPrefixIntegratedStagenet, AddressPrefixIntegratedTestnet, AddressPrefixStagenet, AddressPrefixTestnet, BlockrewardMultiplier, Hash, HashVariant, SmallestUnit, SubAddressPrefix, SubAddressPrefixStagenet, SubAddressPrefixTestnet, Subfamily
- **EthereumSubfamily** (Enum)
  - Namespace: `Miningcore.Configuration`
- **EthereumCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Subfamily
- **ErgoCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
- **PayoutScheme** (Enum)
  - Namespace: `Miningcore.Configuration`
- **ClusterLoggingConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: ApiLogFile, EnableConsoleColors, EnableConsoleLog, GPDRCompliant, Level, LogBaseDirectory, LogFile, PerPoolLogFile
- **NetworkEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Host, Port
- **AuthenticatedNetworkEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Password, User
- **DaemonEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Category, Extra, Http2, HttpPath, Ssl
- **DatabaseConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Database
- **PostgresConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Tls, TlsCert, TlsKey, TlsNoValidate, TlsPassword
- **TcpProxyProtocolConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Enable, Mandatory, ProxyAddresses
- **PoolEndpoint** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Difficulty, ListenAddress, Name, TcpProxyProtocol, Tls, TlsAuto, TlsPfxFile, TlsPfxPassword, VarDiff
- **VarDiffConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: MinDiff, RetargetTime, TargetTime, VariancePercent
- **BanManagerKind** (Enum)
  - Namespace: `Miningcore.Configuration`
- **ClusterBanningConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolShareBasedBanningConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: CheckThreshold, Enabled, InvalidPercent, Time
- **PoolPaymentProcessingConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Enabled, Extra, MinimumPayment, PayoutScheme, PayoutSchemeConfig
- **ClusterPaymentProcessingConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: CoinbaseString, Enabled, Interval
- **PersistenceConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Postgres
- **RewardRecipient** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Address, Percentage, Type
- **EmailSenderConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: FromAddress, FromName
- **PushoverConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Enabled, Token, User
- **AdminNotifications** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: EmailAddress, Enabled, NotifyBlockFound, NotifyPaymentSuccess
- **NotificationsConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Admin, Email, Enabled, Pushover
- **ApiRateLimitConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Disabled, IpWhitelist, Rules
- **ApiTlsConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Enabled, TlsPfxFile, TlsPfxPassword
- **ApiConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: AdminIpWhitelist, Enabled, LegacyNullValueHandling, ListenAddress, MetricsIpWhitelist, Port, RateLimiting, Tls
- **ZmqPubSubEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: SharedEncryptionKey, Topic, Url
- **ShareRelayEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: SharedEncryptionKey, Url
- **ShareRelayConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Connect, PublishUrl, SharedEncryptionKey
- **Statistics** (Class)
  - Namespace: `Miningcore.Configuration`
- **NicehashClusterConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: EnableAutoDiff
- **ClusterMemoryConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Address, Banning, BlockRefreshInterval, ClientConnectionTimeout, Coin, Daemons, Enabled, Extra, Id, JobRebroadcastTimeout, PaymentProcessing, Ports, PubKey, RewardRecipients
- **ClusterConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Api, Banning, ClusterName, CoinTemplates, Logging, Memory, Nicehash, Notifications, PaymentProcessing, Persistence, Pools, ShareRecoveryFile, ShareRelay, ShareRelays, Statistics

### File: ClusterConfigExtensions.cs
- **CoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Source
  - Methods:
    - `GetAlgorithmName()`
- **BitcoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: ComponentContext
  - Methods:
    - `GetAlgorithmName()`
    - `GetNetwork(ChainName chain)`
- **EquihashCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Methods:
    - `GetAlgorithmName()`
    - `GetNetwork(ChainName chain)`
- **EquihashNetworkParams** (Class)
  - Namespace: `Miningcore.Configuration`
- **CryptonoteCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Methods:
    - `GetAlgorithmName()`
- **EthereumCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Methods:
    - `GetAlgorithmName()`
- **ErgoCoinTemplate** (Class)
  - Namespace: `Miningcore.Configuration`
  - Methods:
    - `GetAlgorithmName()`
- **PoolConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Properties: Template

### File: ClusterConfigValidation.cs
- **EmailSenderConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **AdminNotificationsValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **NotificationsConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **NetworkEndpointConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **AuthenticatedNetworkEndpointConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolEndpointValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **ApiConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **VarDiffConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **ClusterConfigValidator** (Class)
  - Namespace: `Miningcore.Configuration`
- **ClusterLoggingConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **VarDiffConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolShareBasedBanningConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolPaymentProcessingConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **ClusterPaymentProcessingConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **PersistenceConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **NetworkEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **AuthenticatedNetworkEndpointConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **EmailSenderConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **AdminNotifications** (Class)
  - Namespace: `Miningcore.Configuration`
- **NotificationsConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **ApiConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **PoolConfig** (Class)
  - Namespace: `Miningcore.Configuration`
- **ClusterConfig** (Class)
  - Namespace: `Miningcore.Configuration`
  - Methods:
    - `Validate()`

### File: CoinTemplateLoader.cs
- **CoinTemplateLoader** (Class)
  - Namespace: `Miningcore.Configuration`
  - Methods:
    - `Load(IComponentContext ctx, string[] coinDefs)`

## Messaging

### File: Abstractions.cs
- **IMessageBus** (Interface)
  - Namespace: `Miningcore.Messaging`

### File: MessageBus.cs
- **MessageBus** (Class)
  - Namespace: `Miningcore.Messaging`
  - Properties: Current
  - Methods:
    - `IsRegistered(Type type, string contract = null)`
- **NotAWeakReference** (Class)
  - Namespace: `Miningcore.Messaging`
  - Properties: Target

## Notifications

### File: MetricsPublisher.cs
- **MetricsPublisher** (Class)
  - Namespace: `Miningcore.Notifications`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`

### File: NotificationService.cs
- **NotificationService** (Class)
  - Namespace: `Miningcore.Notifications`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`
    - `FormatAmount(decimal amount, string poolId)`
    - `SendEmailAsync(string recipient, string subject, string body, CancellationToken ct)`

## Notifications / Messages

### File: BlockNotification.cs
- **BlockNotification** (Class)
  - Namespace: `Miningcore.Notifications.Messages`
  - Properties: BlockHeight, Name, PoolId, Symbol
- **BlockFoundNotification** (Class)
  - Namespace: `Miningcore.Notifications.Messages`
  - Properties: Miner, MinerExplorerLink, Source
- **NewChainHeightNotification** (Class)
  - Namespace: `Miningcore.Notifications.Messages`
- **BlockConfirmationProgressNotification** (Class)
  - Namespace: `Miningcore.Notifications.Messages`
  - Properties: Progress
- **BlockUnlockedNotification** (Class)
  - Namespace: `Miningcore.Notifications.Messages`
  - Properties: BlockHash, BlockType, ExplorerLink, Miner, MinerExplorerLink, Reward, Status

### File: PoolStatusNotification.cs
- **PoolStatus** (Enum)
  - Namespace: `Miningcore.Notifications.Messages`

### File: TelemetryEvent.cs
- **TelemetryCategory** (Enum)
  - Namespace: `Miningcore.Notifications.Messages`

## Crypto

### File: Abstractions.cs
- **IHashAlgorithm** (Interface)
  - Namespace: `Miningcore.Crypto`
- **IHashAlgorithmInit** (Interface)
  - Namespace: `Miningcore.Crypto`

### File: HashAlgorithmFactory.cs
- **HashAlgorithmFactory** (Class)
  - Namespace: `Miningcore.Crypto`
  - Methods:
    - `GetHash(IComponentContext ctx, JObject definition)`

### File: MerkleTree.cs
- **MerkleTree** (Class)
  - Namespace: `Miningcore.Crypto`
  - Properties: Steps
  - Methods:
    - `WithFirst(byte[] first)`

## Crypto / Hashing / Ethash

### File: Dag.cs
- **Dag** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Ethash`
  - Properties: Epoch, LastUsed
  - Methods:
    - `Compute(ILogger logger, byte[] hash, ulong nonce, out byte[] mixDigest, out byte[] result)`
    - `Dispose()`
    - `GenerateAsync(string dagDir, ILogger logger, CancellationToken ct)`
    - `GetDefaultDagDirectory()`

### File: EthashFull.cs
- **EthashFull** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Ethash`
  - Methods:
    - `Dispose()`
    - `GetDagAsync(ulong block, ILogger logger, CancellationToken ct)`

## Crypto / Hashing / Equihash

### File: EquihashSolver.cs
- **EquihashSolver** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Equihash`
  - Methods:
    - `Verify(ReadOnlySpan<byte> header, ReadOnlySpan<byte> solution)`

### File: EquihashSolverFactory.cs
- **EquihashSolverFactory** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Equihash`
  - Methods:
    - `GetSolver(IComponentContext ctx, JObject definition)`

## Crypto / Hashing / Algorithms

### File: DigestReverser.cs
- **DigestReverser** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Algorithms`
  - Methods:
    - `Digest(ReadOnlySpan<byte> data, Span<byte> result, params object[] extra)`

### File: Ghostrider.cs
- **Ghostrider** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Algorithms`
  - Methods:
    - `Digest(ReadOnlySpan<byte> data, Span<byte> result, params object[] extra)`

### File: NullHasher.cs
- **Null** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Algorithms`
  - Methods:
    - `Digest(ReadOnlySpan<byte> data, Span<byte> result, params object[] extra)`

### File: Sha256D.cs
- **Sha256D** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Algorithms`
  - Methods:
    - `Digest(ReadOnlySpan<byte> data, Span<byte> result, params object[] extra)`

### File: Sha256S.cs
- **Sha256S** (Class)
  - Namespace: `Miningcore.Crypto.Hashing.Algorithms`
  - Methods:
    - `Digest(ReadOnlySpan<byte> data, Span<byte> result, params object[] extra)`

## Pushover

### File: PushoverClient.cs
- **PushoverClient** (Class)
  - Namespace: `Miningcore.Pushover`

### File: PushoverConstants.cs
- **PushoverConstants** (Class)
  - Namespace: `Miningcore.Pushover`
- **PushoverMessagePriority** (Enum)
  - Namespace: `Miningcore.Pushover`

### File: PushoverRequest.cs
- **PushoverRequest** (Class)
  - Namespace: `Miningcore.Pushover`
  - Properties: Device, Message, Priority, Sound, Timestamp, Title, Token, User

### File: PushoverResponse.cs
- **PushoverReponse** (Class)
  - Namespace: `Miningcore.Pushover`
  - Properties: Errors, Request, Status, User

## Native

### File: Cryptonight.cs
- **Algorithm** (Enum)
  - Namespace: `Miningcore.Native`
- **Context** (Class)
  - Namespace: `Miningcore.Native`
  - Methods:
    - `Dispose()`

### File: EthHash.cs
- **ethash_h256_t** (Struct)
  - Namespace: `Miningcore.Native`
- **ethash_return_value** (Struct)
  - Namespace: `Miningcore.Native`

### File: KawPow.cs
- **Ethash_hash256** (Struct)
  - Namespace: `Miningcore.Native`
- **Ethash_result** (Struct)
  - Namespace: `Miningcore.Native`

### File: RandomARQ.cs
- **GenContext** (Class)
  - Namespace: `Miningcore.Native`
  - Properties: LastAccess, VmCount
- **RxDataSet** (Class)
  - Namespace: `Miningcore.Native`
  - Methods:
    - `Dispose()`
    - `Init(RandomX.randomx_flags flags, IntPtr cache)`
- **RxVm** (Class)
  - Namespace: `Miningcore.Native`
  - Methods:
    - `CalculateHash(ReadOnlySpan<byte> data, Span<byte> result)`
    - `Dispose()`
    - `Init(ReadOnlySpan<byte> key, RandomX.randomx_flags flags)`

### File: RandomX.cs
- **randomx_flags** (Enum)
  - Namespace: `Miningcore.Native`
- **GenContext** (Class)
  - Namespace: `Miningcore.Native`
  - Properties: LastAccess, VmCount
- **RxDataSet** (Class)
  - Namespace: `Miningcore.Native`
  - Methods:
    - `Dispose()`
    - `Init(randomx_flags flags, IntPtr cache)`
- **RxVm** (Class)
  - Namespace: `Miningcore.Native`
  - Methods:
    - `CalculateHash(ReadOnlySpan<byte> data, Span<byte> result)`
    - `Dispose()`
    - `Init(ReadOnlySpan<byte> key, randomx_flags flags)`

## Nicehash

### File: NicehashService.cs
- **NicehashService** (Class)
  - Namespace: `Miningcore.Nicehash`

## Nicehash / API

### File: NicehashConstants.cs
- **NicehashConstants** (Class)
  - Namespace: `Miningcore.Nicehash.API`

## Mining

### File: Abstractions.cs
- **IMiningPool** (Interface)
  - Namespace: `Miningcore.Mining`

### File: BtStreamReceiver.cs
- **BtStreamReceiver** (Class)
  - Namespace: `Miningcore.Mining`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`

### File: PoolBase.cs
- **PoolBase** (Class)
  - Namespace: `Miningcore.Mining`
  - Methods:
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `ConsiderBan(StratumConnection connection, WorkerContextBase context, PoolShareBasedBanningConfig config)`
    - `CreateWorkerContext()`
    - `ForEachMinerAsync(Func<StratumConnection, CancellationToken, Task> func)`
    - `ForEachMinerAsync(Func<StratumConnection, CancellationToken, Task> func, CancellationToken ct)`
    - `HashrateFromShares(double shares, double interval)`
    - `InitStatsAsync(CancellationToken ct)`
    - `OnConnect(StratumConnection connection, IPEndPoint ipEndPoint)`
    - `OnVarDiffUpdateAsync(StratumConnection connection, double newDiff, CancellationToken _)`
    - `RunAsync(CancellationToken ct)`
    - `RunStratum(CancellationToken ct)`
    - `SetupBanManagement()`
    - `SetupJobManager(CancellationToken ct)`
    - `UpdateVarDiffAsync(StratumConnection connection, bool idle, CancellationToken ct)`
    - `ZombieCheck(StratumConnection connection)`

### File: PoolStartupException.cs
- **PoolStartupException** (Class)
  - Namespace: `Miningcore.Mining`
  - Properties: PoolId

### File: PoolStats.cs
- **PoolStats** (Class)
  - Namespace: `Miningcore.Mining`
  - Properties: ConnectedMiners, PoolHashrate, SharesPerSecond

### File: ShareReceiver.cs
- **ShareReceiver** (Class)
  - Namespace: `Miningcore.Mining`
  - Properties: BlockHeight, Logger, Pool
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`
- **PoolContext** (Class)
  - Namespace: `Miningcore.Mining`
  - Properties: BlockHeight, Logger, Pool

### File: ShareRecorder.cs
- **ShareRecorder** (Class)
  - Namespace: `Miningcore.Mining`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`
    - `RecoverSharesAsync(string filename)`

### File: ShareRelay.cs
- **ShareRelay** (Class)
  - Namespace: `Miningcore.Mining`
  - Methods:
    - `StartAsync(CancellationToken ct)`
    - `StopAsync(CancellationToken ct)`
- **WireFormat** (Enum)
  - Namespace: `Miningcore.Mining`

### File: StatsRecorder.cs
- **StatsRecorder** (Class)
  - Namespace: `Miningcore.Mining`
  - Methods:
    - `ExecuteAsync(CancellationToken ct)`

### File: WorkerContextBase.cs
- **ShareStats** (Class)
  - Namespace: `Miningcore.Mining`
  - Properties: InvalidShares, ValidShares
- **WorkerContextBase** (Class)
  - Namespace: `Miningcore.Mining`
  - Properties: Created, Difficulty, IsAuthorized, IsNicehash, IsSubscribed, LastActivity, Stats, VarDiff
  - Methods:
    - `ApplyPendingDifficulty()`
    - `EnqueueNewDifficulty(double difficulty)`
    - `Init(double difficulty, VarDiffConfig varDiffConfig, IMasterClock clock)`
    - `SetDifficulty(double difficulty)`

## Rpc

### File: RpcClient.cs
- **RpcClient** (Class)
  - Namespace: `Miningcore.Rpc`
  - Methods:
    - `ExecuteAsync(ILogger logger, string method, CancellationToken ct, bool throwOnError = false)`
    - `ExecuteBatchAsync(ILogger logger, CancellationToken ct, params RpcRequest[] batch)`
    - `GetRequestId()`
    - `ZmqSubscribe(ILogger logger, CancellationToken ct, Dictionary<DaemonEndpointConfig, (string Socket, string Topic)`

## Time

### File: Abstractions.cs
- **IMasterClock** (Interface)
  - Namespace: `Miningcore.Time`

### File: StandardClock.cs
- **StandardClock** (Class)
  - Namespace: `Miningcore.Time`

## Persistence

### File: IConnectionFactory.cs
- **IConnectionFactory** (Interface)
  - Namespace: `Miningcore.Persistence`

## Persistence / Repositories

### File: IBalanceRepository.cs
- **IBalanceRepository** (Interface)
  - Namespace: `Miningcore.Persistence.Repositories`

### File: IBlockRepository.cs
- **IBlockRepository** (Interface)
  - Namespace: `Miningcore.Persistence.Repositories`

### File: IMinerRepository.cs
- **IMinerRepository** (Interface)
  - Namespace: `Miningcore.Persistence.Repositories`

### File: IPaymentRepository.cs
- **IPaymentRepository** (Interface)
  - Namespace: `Miningcore.Persistence.Repositories`

### File: IShareRepository.cs
- **IShareRepository** (Interface)
  - Namespace: `Miningcore.Persistence.Repositories`

### File: IStatsRepository.cs
- **IStatsRepository** (Interface)
  - Namespace: `Miningcore.Persistence.Repositories`

## Persistence / Postgres

### File: PgConnectionFactory.cs
- **PgConnectionFactory** (Class)
  - Namespace: `Miningcore.Persistence.Postgres`
  - Methods:
    - `OpenConnectionAsync()`

## Persistence / Postgres / Repositories

### File: BalanceRepository.cs
- **BalanceRepository** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Repositories`
  - Methods:
    - `AddAmountAsync(IDbConnection con, IDbTransaction tx, string poolId, string address, decimal amount, string usage, params string[] tags)`
    - `GetBalanceAsync(IDbConnection con, IDbTransaction tx, string poolId, string address)`
    - `GetBalanceAsync(IDbConnection con, string poolId, string address)`
    - `GetBalanceChangeCountByTagAsync(IDbConnection con, IDbTransaction tx, string poolId, string tag)`
    - `GetBalanceChangesByTagAsync(IDbConnection con, IDbTransaction tx, string poolId, string tag)`
    - `GetPoolBalancesOverThresholdAsync(IDbConnection con, string poolId, decimal minimum)`

### File: BlockRepository.cs
- **BlockRepository** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Repositories`
  - Methods:
    - `DeleteBlockAsync(IDbConnection con, IDbTransaction tx, Block block)`
    - `GetBlockBeforeAsync(IDbConnection con, string poolId, BlockStatus[] status, DateTime before)`
    - `GetBlockByHeightAsync(IDbConnection con, string poolId, long height)`
    - `GetPendingBlocksForPoolAsync(IDbConnection con, string poolId)`
    - `GetPoolBlockCountAsync(IDbConnection con, string poolId, CancellationToken ct)`
    - `InsertAsync(IDbConnection con, IDbTransaction tx, Block block)`
    - `PageBlocksAsync(IDbConnection con, BlockStatus[] status, int page, int pageSize, CancellationToken ct)`
    - `UpdateBlockAsync(IDbConnection con, IDbTransaction tx, Block block)`

### File: MinerRepository.cs
- **MinerRepository** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Repositories`
  - Methods:
    - `GetSettingsAsync(IDbConnection con, IDbTransaction tx, string poolId, string address)`
    - `UpdateSettingsAsync(IDbConnection con, IDbTransaction tx, MinerSettings settings)`

### File: PaymentRepository.cs
- **PaymentRepository** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Repositories`
  - Methods:
    - `BatchInsertAsync(IDbConnection con, IDbTransaction tx, IEnumerable<Payment> payments)`
    - `GetBalanceChangesCountAsync(IDbConnection con, string poolId, string address = null)`
    - `GetMinerPaymentsByDayCountAsync(IDbConnection con, string poolId, string address)`
    - `GetPaymentsCountAsync(IDbConnection con, string poolId, string address, CancellationToken ct)`
    - `InsertAsync(IDbConnection con, IDbTransaction tx, Payment payment)`
    - `PageBalanceChangesAsync(IDbConnection con, string poolId, string address, int page, int pageSize, CancellationToken ct)`
    - `PageMinerPaymentsByDayAsync(IDbConnection con, string poolId, string address, int page, int pageSize, CancellationToken ct)`
    - `PagePaymentsAsync(IDbConnection con, string poolId, string address, int page, int pageSize, CancellationToken ct)`

### File: ShareRepository.cs
- **ShareRepository** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Repositories`
  - Methods:
    - `BatchInsertAsync(IDbConnection con, IDbTransaction tx, IEnumerable<Share> shares, CancellationToken ct)`
    - `CountSharesBeforeAsync(IDbConnection con, IDbTransaction tx, string poolId, DateTime before, CancellationToken ct)`
    - `CountSharesByMinerAsync(IDbConnection con, IDbTransaction tx, string poolId, string miner, CancellationToken ct)`
    - `DeleteSharesBeforeAsync(IDbConnection con, IDbTransaction tx, string poolId, DateTime before, CancellationToken ct)`
    - `DeleteSharesByMinerAsync(IDbConnection con, IDbTransaction tx, string poolId, string miner, CancellationToken ct)`
    - `GetHashAccumulationBetweenAsync(IDbConnection con, string poolId, DateTime start, DateTime end, CancellationToken ct)`
    - `GetRecentyUsedIpAddressesAsync(IDbConnection con, IDbTransaction tx, string poolId, string miner, CancellationToken ct)`

### File: StatsRepository.cs
- **StatsRepository** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Repositories`
  - Methods:
    - `DeleteMinerStatsBeforeAsync(IDbConnection con, DateTime date, CancellationToken ct)`
    - `DeletePoolStatsBeforeAsync(IDbConnection con, DateTime date, CancellationToken ct)`
    - `GetLastPoolStatsAsync(IDbConnection con, string poolId, CancellationToken ct)`
    - `GetMinerStatsAsync(IDbConnection con, IDbTransaction tx, string poolId, string miner, CancellationToken ct)`
    - `GetPoolMinerWorkerHashratesAsync(IDbConnection con, string poolId, CancellationToken ct)`
    - `GetTotalPoolPaymentsAsync(IDbConnection con, string poolId, CancellationToken ct)`
    - `InsertMinerWorkerPerformanceStatsAsync(IDbConnection con, IDbTransaction tx, MinerWorkerPerformanceStats stats, CancellationToken ct)`
    - `InsertPoolStatsAsync(IDbConnection con, IDbTransaction tx, PoolStats stats, CancellationToken ct)`

## Persistence / Postgres / Entities

### File: Balance.cs
- **Balance** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: Address, Amount, Created, PoolId, Updated

### File: BalanceChange.cs
- **BalanceChange** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: Address, Amount, Created, Id, PoolId, Tags, Usage

### File: Block.cs
- **Block** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: BlockHeight, ConfirmationProgress, Created, Hash, Id, Miner, NetworkDifficulty, PoolId, Reward, Source, Status, TransactionConfirmationData, Type

### File: MinerSettings.cs
- **MinerSettings** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: Address, Created, PaymentThreshold, PoolId, Updated

### File: MinerWorkerPerformanceStats.cs
- **MinerWorkerPerformanceStats** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: Created, Hashrate, Id, Miner, Partition, PoolId, SharesPerSecond, Worker

### File: Payment.cs
- **Payment** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: Address, Amount, Coin, Created, Id, PoolId, TransactionConfirmationData

### File: PoolStats.cs
- **PoolStats** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: BlockHeight, ConnectedMiners, ConnectedPeers, Created, Id, NetworkDifficulty, NetworkHashrate, PoolHashrate, PoolId, SharesPerSecond

### File: Share.cs
- **Share** (Class)
  - Namespace: `Miningcore.Persistence.Postgres.Entities`
  - Properties: BlockHeight, Created, Difficulty, IpAddress, Miner, NetworkDifficulty, PoolId, Source, UserAgent, Worker

## Persistence / Model

### File: Block.cs
- **Block** (Class)
  - Namespace: `Miningcore.Persistence.Model`
  - Properties: BlockHeight, ConfirmationProgress, Created, Hash, Id, Miner, NetworkDifficulty, PoolId, Reward, Source, Status, TransactionConfirmationData, Type

### File: BlockStatus.cs
- **BlockStatus** (Enum)
  - Namespace: `Miningcore.Persistence.Model`

### File: MinerSettings.cs
- **MinerSettings** (Class)
  - Namespace: `Miningcore.Persistence.Model`
  - Properties: Address, Created, PaymentThreshold, PoolId, Updated

### File: MinerWorkerPerformanceStats.cs
- **MinerWorkerPerformanceStats** (Class)
  - Namespace: `Miningcore.Persistence.Model`
  - Properties: Created, Hashrate, Miner, PoolId, SharesPerSecond, Worker

### File: SampleInterval.cs
- **SampleInterval** (Enum)
  - Namespace: `Miningcore.Persistence.Model`

### File: SampleRange.cs
- **SampleRange** (Enum)
  - Namespace: `Miningcore.Persistence.Model`

## Persistence / Model / Projections

### File: MinerStats.cs
- **MinerStats** (Class)
  - Namespace: `Miningcore.Persistence.Model.Projections`
  - Properties: LastPayment, PendingBalance, PendingShares, Performance, PerformanceStats, TodayPaid, TotalPaid

## Persistence / Dummy

### File: DummyConnectionFactory.cs
- **DummyConnectionFactory** (Class)
  - Namespace: `Miningcore.Persistence.Dummy`
  - Methods:
    - `OpenConnectionAsync()`

## Blockchain

### File: Abstractions.cs
- **BlockchainStats** (Class)
  - Namespace: `Miningcore.Blockchain`
  - Properties: BlockHeight, ConnectedPeers, NetworkDifficulty, NetworkHashrate, NetworkType, NextNetworkBits, NextNetworkTarget, RewardType
- **IExtraNonceProvider** (Interface)
  - Namespace: `Miningcore.Blockchain`

### File: CoinMetaData.cs
- **CoinMetaData** (Class)
  - Namespace: `Miningcore.Blockchain`

### File: Constants.cs
- **JobRefreshBy** (Class)
  - Namespace: `Miningcore.Blockchain`

### File: ExtraNonceProviderBase.cs
- **ExtraNonceProviderBase** (Class)
  - Namespace: `Miningcore.Blockchain`
  - Methods:
    - `Next()`

### File: JobManagerBase.cs
- **JobManagerBase** (Class)
  - Namespace: `Miningcore.Blockchain`
  - Methods:
    - `AreDaemonsConnectedAsync(CancellationToken ct)`
    - `AreDaemonsHealthyAsync(CancellationToken ct)`
    - `BtStreamSubscribe(ZmqPubSubEndpointConfig config)`
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `ConfigureDaemons()`
    - `EnsureDaemonsSynchedAsync(CancellationToken ct)`
    - `NextJobId(string format = null)`
    - `OnBlockFound()`
    - `PostStartInitAsync(CancellationToken ct)`
    - `StartAsync(CancellationToken ct)`
    - `StartDaemonAsync(CancellationToken ct)`

### File: Share.cs
- **Share** (Class)
  - Namespace: `Miningcore.Blockchain`
  - Properties: BlockHash, BlockHeight, BlockReward, BlockRewardDouble, BlockType, Created, Difficulty, IpAddress, IsBlockCandidate, Miner, NetworkDifficulty, PoolId, Source, TransactionConfirmationData, UserAgent, Worker

## Blockchain / Ethereum

### File: EthereumConstants.cs
- **EthereumConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
- **CallistoConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
- **EthOneConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
- **PinkConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
- **EthereumNetworkType** (Enum)
  - Namespace: `Miningcore.Blockchain.Ethereum`
- **GethChainType** (Enum)
  - Namespace: `Miningcore.Blockchain.Ethereum`
- **EthCommands** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`

### File: EthereumExtraNonceProvider.cs
- **EthereumExtraNonceProvider** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`

### File: EthereumJob.cs
- **EthereumJob** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
  - Properties: BlockTemplate, Id
  - Methods:
    - `GetJobParamsForStratum()`
    - `GetWorkParamsForStratum(EthereumWorkerContext context)`
    - `SubmitResult(Share Share, string FullNonceHex = null, string HeaderHash = null, string MixHash = null)`

### File: EthereumJobManager.cs
- **EthereumJobManager** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
  - Properties: BlockchainStats, Jobs
  - Methods:
    - `AreDaemonsConnectedAsync(CancellationToken ct)`
    - `AreDaemonsHealthyAsync(CancellationToken ct)`
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `ConfigureDaemons()`
    - `EnsureDaemonsSynchedAsync(CancellationToken ct)`
    - `GetJobParamsForStratum()`
    - `GetWorkParamsForStratum(EthereumWorkerContext context)`
    - `PostStartInitAsync(CancellationToken ct)`
    - `PrepareWorker(StratumConnection client)`
    - `SetupJobUpdates(CancellationToken ct)`
    - `SubmitShareV1Async(StratumConnection worker, string[] request, string workerName, CancellationToken ct)`
    - `SubmitShareV2Async(StratumConnection worker, string[] request, CancellationToken ct)`
    - `UpdateJob(CancellationToken ct, string via = null)`
    - `UpdateJob(EthereumBlockTemplate blockTemplate, string via = null)`
    - `ValidateAddress(string address)`

### File: EthereumPayoutHandler.cs
- **EthereumPayoutHandler** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
  - Methods:
    - `AdjustBlockEffort(double effort)`
    - `ClassifyBlocksAsync(IMiningPool pool, Block[] blocks, CancellationToken ct)`
    - `ConfigureAsync(ClusterConfig cc, PoolConfig pc, CancellationToken ct)`
    - `PayoutAsync(IMiningPool pool, Balance[] balances, CancellationToken ct)`
    - `UpdateBlockRewardBalancesAsync(IDbConnection con, IDbTransaction tx, IMiningPool pool, Block block, CancellationToken ct)`

### File: EthereumPool.cs
- **EthereumPool** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
  - Methods:
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `CreateWorkerContext()`
    - `EnsureProtocolVersion(EthereumWorkerContext context, int version)`
    - `HashrateFromShares(double shares, double interval)`
    - `InitStatsAsync(CancellationToken ct)`
    - `OnNewJobAsync()`
    - `OnVarDiffUpdateAsync(StratumConnection connection, double newDiff, CancellationToken ct)`
    - `SetupJobManager(CancellationToken ct)`

### File: EthereumStratumMethods.cs
- **EthereumStratumMethods** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`

### File: EthereumUtils.cs
- **EthereumUtils** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`

### File: EthereumWorkerContext.cs
- **EthereumWorkerContext** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum`
  - Properties: ExtraNonce1, Miner, ProtocolVersion, Worker

## Blockchain / Ethereum / DaemonResponses

### File: GetBlockResponse.cs
- **Transaction** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.DaemonResponses`
  - Properties: BlockHash, From, Gas, GasPrice, Hash, Input, Nonce, To, Value
- **Block** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.DaemonResponses`
  - Properties: BaseFeePerGas, Difficulty, ExtraData, GasLimit, GasUsed, Hash, LogsBloom, Miner, Nonce, ParentHash, ReceiptsRoot, SealFields, Sha3Uncles, Size, StateRoot, Timestamp, TotalDifficulty, Transactions, TransactionsRoot, Uncles

### File: GetSyncStateResponse.cs
- **SyncState** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.DaemonResponses`
  - Properties: StartingBlock

### File: GetTransactionReceiptResponse.cs
- **TransactionReceipt** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.DaemonResponses`
  - Properties: BlockHash, BlockNumber, ContractAddress, CummulativeGasUsed, GasUsed, Index, TransactionHash

## Blockchain / Ethereum / Configuration

### File: EthereumDaemonEndpointConfigExtra.cs
- **EthereumDaemonEndpointConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.Configuration`
  - Properties: HttpPathWs, NotifyWorkUrl, SslWs

### File: EthereumPoolConfigExtra.cs
- **EthereumPoolConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.Configuration`
  - Properties: BtStream, ChainTypeOverride, DagDir

### File: EthereumPoolPaymentProcessingConfigExtra.cs
- **EthereumPoolPaymentProcessingConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.Configuration`
  - Properties: BlockSearchOffset, Gas, KeepTransactionFees, KeepUncles, MaxFeePerGas

## Blockchain / Ethereum / DaemonRequests

### File: SendTransactionRequest.cs
- **SendTransactionRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.DaemonRequests`
  - Properties: Data, From, MaxFeePerGas, MaxPriorityFeePerGas, To, Value
- **SendTransactionRequestPink** (Class)
  - Namespace: `Miningcore.Blockchain.Ethereum.DaemonRequests`
  - Properties: Data, From, To, Value

## Blockchain / Ergo

### File: ErgoClientExtensions.cs
- **ErgoClient** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: RequestHeaders

### File: ErgoClientFactory.cs
- **ErgoClientFactory** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Methods:
    - `CreateClient(PoolConfig poolConfig, ClusterConfig clusterConfig, ILogger logger)`

### File: ErgoConstants.cs
- **ErgoConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`

### File: ErgoExtraNonceProvider.cs
- **ErgoExtraNonceProvider** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`

### File: ErgoJob.cs
- **ErgoJob** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BlockTemplate, Difficulty, JobId
  - Methods:
    - `CalcN(uint height)`
    - `GetJobParams(bool isNew)`
    - `Init(WorkMessage blockTemplate, int blockVersion, int extraNonceSize, string jobId)`
    - `ProcessShare(StratumConnection worker, string extraNonce2, string nTime, string nonce)`
    - `ProcessShareInternal(StratumConnection worker, string nonce)`
    - `RegisterSubmit(string nTime, string nonce)`
    - `SerializeCoinbase(string msg, string nonce)`

### File: ErgoJobManager.cs
- **ErgoJobManager** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BlockchainStats, Jobs
  - Methods:
    - `AreDaemonsConnectedAsync(CancellationToken ct)`
    - `AreDaemonsHealthyAsync(CancellationToken ct)`
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `ConfigureDaemons()`
    - `EnsureDaemonsSynchedAsync(CancellationToken ct)`
    - `GetSubscriberData(StratumConnection worker)`
    - `PostStartInitAsync(CancellationToken ct)`
    - `SubmitShareAsync(StratumConnection worker, object submission, CancellationToken ct)`
    - `ValidateAddress(string address, CancellationToken ct)`

### File: ErgoPayoutHandler.cs
- **ErgoPayoutHandler** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Methods:
    - `AdjustBlockEffort(double effort)`
    - `AdjustShareDifficulty(double difficulty)`
    - `ClassifyBlocksAsync(IMiningPool pool, Block[] blocks, CancellationToken ct)`
    - `ConfigureAsync(ClusterConfig cc, PoolConfig pc, CancellationToken ct)`
    - `PayoutAsync(IMiningPool pool, Balance[] balances, CancellationToken ct)`
- **PaymentException** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`

### File: ErgoPool.cs
- **ErgoPool** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Methods:
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `CreateWorkerContext()`
    - `HashrateFromShares(double shares, double interval)`
    - `InitStatsAsync(CancellationToken ct)`
    - `OnAuthorizeAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest, CancellationToken ct)`
    - `OnNewJobAsync(object[] jobParams)`
    - `OnSubmitAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest, CancellationToken ct)`
    - `OnSubscribeAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest)`
    - `OnVarDiffUpdateAsync(StratumConnection connection, double newDiff, CancellationToken ct)`
    - `SetupJobManager(CancellationToken ct)`

### File: ErgoWorkerContext.cs
- **ErgoWorkerContext** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: ExtraNonce1, Miner, Worker

## Blockchain / Ergo / RPC

### File: ErgoClient.cs
- **ErgoClient** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Object, ReadResponseAsString, Text
  - Methods:
    - `AddBoxAsync(ScanIdsBox body)`
    - `AddBoxAsync(ScanIdsBox body, System.Threading.CancellationToken cancellationToken)`
    - `AddressToBytesAsync(string address)`
    - `AddressToBytesAsync(string address, System.Threading.CancellationToken cancellationToken)`
    - `AddressToRawAsync(string address)`
    - `AddressToRawAsync(string address, System.Threading.CancellationToken cancellationToken)`
    - `AddressToTreeAsync(string address)`
    - `AddressToTreeAsync(string address, System.Threading.CancellationToken cancellationToken)`
    - `CheckAddressValidityAsync(string address)`
    - `CheckAddressValidityAsync(string address, System.Threading.CancellationToken cancellationToken)`
    - `CheckSeedAsync(CheckWallet body)`
    - `CheckSeedAsync(CheckWallet body, System.Threading.CancellationToken cancellationToken)`
    - `CheckTransactionAsync(ErgoTransaction body)`
    - `CheckTransactionAsync(ErgoTransaction body, System.Threading.CancellationToken cancellationToken)`
    - `ConnectToPeerAsync(string body)`
    - `ConnectToPeerAsync(string body, System.Threading.CancellationToken cancellationToken)`
    - `DeregisterScanAsync(ScanId body)`
    - `DeregisterScanAsync(ScanId body, System.Threading.CancellationToken cancellationToken)`
    - `EmissionAtAsync(int blockHeight)`
    - `EmissionAtAsync(int blockHeight, System.Threading.CancellationToken cancellationToken)`
    - `EmissionScriptsAsync()`
    - `EmissionScriptsAsync(System.Threading.CancellationToken cancellationToken)`
    - `ErgoTreeToAddressAsync(string ergoTreeHex)`
    - `ErgoTreeToAddressAsync(string ergoTreeHex, System.Threading.CancellationToken cancellationToken)`
    - `ExecuteWithContextAsync(ExecuteScript body)`
    - `ExecuteWithContextAsync(ExecuteScript body, System.Threading.CancellationToken cancellationToken)`
    - `ExtractHintsAsync(HintExtractionRequest body)`
    - `ExtractHintsAsync(HintExtractionRequest body, System.Threading.CancellationToken cancellationToken)`
    - `GenerateCommitmentsAsync(GenerateCommitmentsRequest body)`
    - `GenerateCommitmentsAsync(GenerateCommitmentsRequest body, System.Threading.CancellationToken cancellationToken)`
    - `GenesisBoxesAsync()`
    - `GenesisBoxesAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetAllPeersAsync()`
    - `GetAllPeersAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetBlacklistedPeersAsync()`
    - `GetBlacklistedPeersAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetBlockHeaderByIdAsync(string headerId)`
    - `GetBlockHeaderByIdAsync(string headerId, System.Threading.CancellationToken cancellationToken)`
    - `GetBlockTransactionsByIdAsync(string headerId)`
    - `GetBlockTransactionsByIdAsync(string headerId, System.Threading.CancellationToken cancellationToken)`
    - `GetBoxByIdAsync(string boxId)`
    - `GetBoxByIdAsync(string boxId, System.Threading.CancellationToken cancellationToken)`
    - `GetBoxByIdBinaryAsync(string boxId)`
    - `GetBoxByIdBinaryAsync(string boxId, System.Threading.CancellationToken cancellationToken)`
    - `GetBoxWithPoolByIdAsync(string boxId)`
    - `GetBoxWithPoolByIdAsync(string boxId, System.Threading.CancellationToken cancellationToken)`
    - `GetBoxWithPoolByIdBinaryAsync(string boxId)`
    - `GetBoxWithPoolByIdBinaryAsync(string boxId, System.Threading.CancellationToken cancellationToken)`
    - `GetBoxesBinaryProofAsync(System.Collections.Generic.IEnumerable<string> body)`
    - `GetBoxesBinaryProofAsync(System.Collections.Generic.IEnumerable<string> body, System.Threading.CancellationToken cancellationToken)`
    - `GetChainSliceAsync(int? fromHeight, int? toHeight)`
    - `GetChainSliceAsync(int? fromHeight, int? toHeight, System.Threading.CancellationToken cancellationToken)`
    - `GetConnectedPeersAsync()`
    - `GetConnectedPeersAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetExpectedWaitTimeAsync(int fee, int txSize)`
    - `GetExpectedWaitTimeAsync(int fee, int txSize, System.Threading.CancellationToken cancellationToken)`
    - `GetFeeHistogramAsync(int? bins, long? maxtime)`
    - `GetFeeHistogramAsync(int? bins, long? maxtime, System.Threading.CancellationToken cancellationToken)`
    - `GetFullBlockAtAsync(int blockHeight)`
    - `GetFullBlockAtAsync(int blockHeight, System.Threading.CancellationToken cancellationToken)`
    - `GetFullBlockByIdAsync(string headerId)`
    - `GetFullBlockByIdAsync(string headerId, System.Threading.CancellationToken cancellationToken)`
    - `GetHeaderIdsAsync(int? limit, int? offset)`
    - `GetHeaderIdsAsync(int? limit, int? offset, System.Threading.CancellationToken cancellationToken)`
    - `GetLastHeadersAsync(double count)`
    - `GetLastHeadersAsync(double count, System.Threading.CancellationToken cancellationToken)`
    - `GetModifierByIdAsync(string modifierId)`
    - `GetModifierByIdAsync(string modifierId, System.Threading.CancellationToken cancellationToken)`
    - `GetNodeInfoAsync()`
    - `GetNodeInfoAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetPeersStatusAsync()`
    - `GetPeersStatusAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetPeersSyncInfoAsync()`
    - `GetPeersSyncInfoAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetPeersTrackInfoAsync()`
    - `GetPeersTrackInfoAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetPopowHeaderByHeightAsync(int height)`
    - `GetPopowHeaderByHeightAsync(int height, System.Threading.CancellationToken cancellationToken)`
    - `GetPopowHeaderByIdAsync(string headerId)`
    - `GetPopowHeaderByIdAsync(string headerId, System.Threading.CancellationToken cancellationToken)`
    - `GetPopowProofAsync(double minChainLength, double suffixLength)`
    - `GetPopowProofAsync(double minChainLength, double suffixLength, System.Threading.CancellationToken cancellationToken)`
    - `GetPopowProofByHeaderIdAsync(double minChainLength, double suffixLength, string headerId)`
    - `GetPopowProofByHeaderIdAsync(double minChainLength, double suffixLength, string headerId, System.Threading.CancellationToken cancellationToken)`
    - `GetProofForTxAsync(string headerId, string txId)`
    - `GetProofForTxAsync(string headerId, string txId, System.Threading.CancellationToken cancellationToken)`
    - `GetRandomSeedAsync()`
    - `GetRandomSeedAsync(System.Threading.CancellationToken cancellationToken)`
    - `GetRandomSeedWithLengthAsync(string length)`
    - `GetRandomSeedWithLengthAsync(string length, System.Threading.CancellationToken cancellationToken)`
    - `GetRecommendedFeeAsync(int waitTime, int txSize)`
    - `GetRecommendedFeeAsync(int waitTime, int txSize, System.Threading.CancellationToken cancellationToken)`
    - `GetUnconfirmedTransactionsAsync(int? limit, int? offset)`
    - `GetUnconfirmedTransactionsAsync(int? limit, int? offset, System.Threading.CancellationToken cancellationToken)`
    - `GetWalletStatusAsync()`
    - `GetWalletStatusAsync(System.Threading.CancellationToken cancellationToken)`
    - `HashBlake2bAsync(string body)`
    - `HashBlake2bAsync(string body, System.Threading.CancellationToken cancellationToken)`
    - `ListAllScansAsync()`
    - `ListAllScansAsync(System.Threading.CancellationToken cancellationToken)`
    - `ListSpentScansAsync(int scanId, int? minConfirmations, int? minInclusionHeight)`
    - `ListSpentScansAsync(int scanId, int? minConfirmations, int? minInclusionHeight, System.Threading.CancellationToken cancellationToken)`
    - `ListUnspentScansAsync(int scanId, int? minConfirmations, int? minInclusionHeight)`
    - `ListUnspentScansAsync(int scanId, int? minConfirmations, int? minInclusionHeight, System.Threading.CancellationToken cancellationToken)`
    - `MiningReadMinerRewardAddressAsync()`
    - `MiningReadMinerRewardAddressAsync(System.Threading.CancellationToken cancellationToken)`
    - `MiningReadMinerRewardPubkeyAsync()`
    - `MiningReadMinerRewardPubkeyAsync(System.Threading.CancellationToken cancellationToken)`
    - `MiningRequestBlockCandidateAsync()`
    - `MiningRequestBlockCandidateAsync(System.Threading.CancellationToken cancellationToken)`
    - `MiningRequestBlockCandidateWithMandatoryTransactionsAsync(System.Collections.Generic.IEnumerable<ErgoTransaction> body)`
    - `MiningRequestBlockCandidateWithMandatoryTransactionsAsync(System.Collections.Generic.IEnumerable<ErgoTransaction> body, System.Threading.CancellationToken cancellationToken)`
    - `MiningSubmitSolutionAsync(PowSolutions body)`
    - `MiningSubmitSolutionAsync(PowSolutions body, System.Threading.CancellationToken cancellationToken)`
    - `NodeShutdownAsync()`
    - `NodeShutdownAsync(System.Threading.CancellationToken cancellationToken)`
    - `RawToAddressAsync(string pubkeyHex)`
    - `RawToAddressAsync(string pubkeyHex, System.Threading.CancellationToken cancellationToken)`
    - `RegisterScanAsync(ScanRequest body)`
    - `RegisterScanAsync(ScanRequest body, System.Threading.CancellationToken cancellationToken)`
    - `ScanStopTrackingAsync(ScanIdBoxId body)`
    - `ScanStopTrackingAsync(ScanIdBoxId body, System.Threading.CancellationToken cancellationToken)`
    - `ScriptP2SAddressAsync(SourceHolder body)`
    - `ScriptP2SAddressAsync(SourceHolder body, System.Threading.CancellationToken cancellationToken)`
    - `ScriptP2SHAddressAsync(SourceHolder body)`
    - `ScriptP2SHAddressAsync(SourceHolder body, System.Threading.CancellationToken cancellationToken)`
    - `SendMinedBlockAsync(FullBlock body)`
    - `SendMinedBlockAsync(FullBlock body, System.Threading.CancellationToken cancellationToken)`
    - `SendTransactionAsync(ErgoTransaction body)`
    - `SendTransactionAsync(ErgoTransaction body, System.Threading.CancellationToken cancellationToken)`
    - `WalletAddressesAsync()`
    - `WalletAddressesAsync(System.Threading.CancellationToken cancellationToken)`
    - `WalletBalancesAsync()`
    - `WalletBalancesAsync(System.Threading.CancellationToken cancellationToken)`
    - `WalletBalancesUnconfirmedAsync()`
    - `WalletBalancesUnconfirmedAsync(System.Threading.CancellationToken cancellationToken)`
    - `WalletBoxesAsync(int? minConfirmations, int? minInclusionHeight)`
    - `WalletBoxesAsync(int? minConfirmations, int? minInclusionHeight, System.Threading.CancellationToken cancellationToken)`
    - `WalletBoxesCollectAsync(BoxesRequestHolder body)`
    - `WalletBoxesCollectAsync(BoxesRequestHolder body, System.Threading.CancellationToken cancellationToken)`
    - `WalletDeriveKeyAsync(DeriveKey body)`
    - `WalletDeriveKeyAsync(DeriveKey body, System.Threading.CancellationToken cancellationToken)`
    - `WalletDeriveNextKeyAsync()`
    - `WalletDeriveNextKeyAsync(System.Threading.CancellationToken cancellationToken)`
    - `WalletGetTransactionAsync(string id)`
    - `WalletGetTransactionAsync(string id, System.Threading.CancellationToken cancellationToken)`
    - `WalletInitAsync(InitWallet body)`
    - `WalletInitAsync(InitWallet body, System.Threading.CancellationToken cancellationToken)`
    - `WalletLockAsync()`
    - `WalletLockAsync(System.Threading.CancellationToken cancellationToken)`
    - `WalletPaymentTransactionGenerateAndSendAsync(System.Collections.Generic.IEnumerable<PaymentRequest> body)`
    - `WalletPaymentTransactionGenerateAndSendAsync(System.Collections.Generic.IEnumerable<PaymentRequest> body, System.Threading.CancellationToken cancellationToken)`
    - `WalletRescanAsync(Body? body)`
    - `WalletRescanAsync(Body? body, System.Threading.CancellationToken cancellationToken)`
    - `WalletRestoreAsync(RestoreWallet body)`
    - `WalletRestoreAsync(RestoreWallet body, System.Threading.CancellationToken cancellationToken)`
    - `WalletTransactionGenerateAndSendAsync(RequestsHolder body)`
    - `WalletTransactionGenerateAndSendAsync(RequestsHolder body, System.Threading.CancellationToken cancellationToken)`
    - `WalletTransactionGenerateAsync(RequestsHolder body)`
    - `WalletTransactionGenerateAsync(RequestsHolder body, System.Threading.CancellationToken cancellationToken)`
    - `WalletTransactionSignAsync(TransactionSigningRequest body)`
    - `WalletTransactionSignAsync(TransactionSigningRequest body, System.Threading.CancellationToken cancellationToken)`
    - `WalletTransactionsAsync(int? minInclusionHeight, int? maxInclusionHeight, int? minConfirmations, int? maxConfirmations)`
    - `WalletTransactionsAsync(int? minInclusionHeight, int? maxInclusionHeight, int? minConfirmations, int? maxConfirmations, System.Threading.CancellationToken cancellationToken)`
    - `WalletTransactionsByScanIdAsync(int scanId, int? minInclusionHeight, int? maxInclusionHeight, int? minConfirmations, int? maxConfirmations, bool? includeUnconfirmed)`
    - `WalletTransactionsByScanIdAsync(int scanId, int? minInclusionHeight, int? maxInclusionHeight, int? minConfirmations, int? maxConfirmations, bool? includeUnconfirmed, System.Threading.CancellationToken cancellationToken)`
    - `WalletUnlockAsync(UnlockWallet body)`
    - `WalletUnlockAsync(UnlockWallet body, System.Threading.CancellationToken cancellationToken)`
    - `WalletUnsignedTransactionGenerateAsync(RequestsHolder body)`
    - `WalletUnsignedTransactionGenerateAsync(RequestsHolder body, System.Threading.CancellationToken cancellationToken)`
    - `WalletUnspentBoxesAsync(int? minConfirmations, int? minInclusionHeight)`
    - `WalletUnspentBoxesAsync(int? minConfirmations, int? minInclusionHeight, System.Threading.CancellationToken cancellationToken)`
    - `WalletUpdateChangeAddressAsync(string body)`
    - `WalletUpdateChangeAddressAsync(string body, System.Threading.CancellationToken cancellationToken)`
- **ObjectResponseResult** (Struct)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Object, Text
- **ErgoTransactionInput** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BoxId, SpendingProof
- **ErgoTransactionDataInput** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BoxId
- **ErgoTransactionUnsignedInput** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BoxId, Extension
- **SpendingProof** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Extension, ProofBytes
- **SerializedBox** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BoxId, Bytes
- **ScriptBytes** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Bytes
- **ErgoTransactionOutput** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AdditionalRegisters, Address, Assets, BoxId, CreationHeight, ErgoTree, Index, TransactionId, Value
- **WalletBox** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, Box, CreationOutIndex, CreationTransaction, InclusionHeight, Onchain, Scans, Spent
- **UnsignedErgoTransaction** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputs, Id, Inputs, Outputs
- **ErgoTransaction** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputs, Id, Inputs, Outputs, Size
- **WalletTransaction** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputs, Id, InclusionHeight, Inputs, NumConfirmations, Outputs, Scans, Size
- **RewardAddress** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: RewardAddress1
- **RewardPubKey** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: RewardPubkey
- **DhtSecret** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: G, H, Secret, U, V
- **TransactionSigningRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputsRaw, Hints, InputsRaw, Secrets, Tx
- **AddressHolder** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address
- **BoxesRequestHolder** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: TargetAssets, TargetBalance
- **RequestsHolder** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputsRaw, Fee, InputsRaw, Requests
- **SourceHolder** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Source
- **ErgoLikeTransaction** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputs, Id, Inputs, Outputs
- **SigmaHeader** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AdProofsId, AdProofsRoot, ExtensionHash, ExtensionId, ExtensionRoot, Height, Id, MinerPk, NBits, ParentId, PowDistance, PowNonce, PowOnetimePk, PowSolutions, Size, StateRoot, Timestamp, TransactionsId, TransactionsRoot, Version, Votes
- **PreHeader** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Height, MinerPk, NBits, ParentId, Timestamp, Version, Votes
- **AvlTreeData** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Digest, KeyLength, TreeFlags
- **ErgoLikeContext** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BoxesToSpend, CostLimit, DataBoxes, Extension, Headers, InitCost, LastBlockUtxoRoot, PreHeader, SelfIndex, SpendingTransaction, ValidationSettings
- **ExecuteScript** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Script
- **SigmaBoolean** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Condition, G, H, Op, U, V
- **SigmaBooleanAndPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Args
- **SigmaBooleanOrPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Args
- **SigmaBooleanThresholdPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Args
- **CryptoResult** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Cost, Value
- **ScanningPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Predicate
- **ContainsPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Bytes, Register
- **EqualsPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Bytes, Register
- **ContainsAssetPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AssetId
- **AndPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Args
- **OrPredicate** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Args
- **ScanRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: RemoveOffchain, ScanName, TrackingRule, WalletInteraction
- **Scan** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: RemoveOffchain, ScanId, ScanName, TrackingRule, WalletInteraction
- **ScanId** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: ScanId1
- **ScanIdBoxId** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BoxId, ScanId
- **ScanIdsBox** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Box, ScanIds
- **DlogCommitment** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: A, R
- **HintExtractionRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputsRaw, InputsRaw, Real, Simulated, Tx
- **Commitment** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: A, B, Hint, Position, Pubkey, Type
- **SecretProven** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Challenge, Hint, Position, Proof, Pubkey
- **InputHints** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **TransactionHintsBag** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: PublicHints, SecretHints
- **GenerateCommitmentsRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DataInputsRaw, InputsRaw, Secrets, Tx
- **PaymentRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, Assets, Registers, Value
- **BurnTokensRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AssetsToBurn
- **AssetIssueRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, Amount, Decimals, Description, ErgValue, Name, Registers
- **FullBlock** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AdProofs, BlockTransactions, Extension, Header, Size
- **PowSolutions** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: D, N, Pk, W
- **BlockHeaderWithoutPow** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AdProofsId, AdProofsRoot, Difficulty, ExtensionHash, ExtensionId, Height, Id, NBits, ParentId, Size, StateRoot, Timestamp, TransactionsId, TransactionsRoot, Version, Votes
- **PopowHeader** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Header, Interlinks
- **NipopowProof** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: K, M, Prefix, SuffixHead, SuffixTail
- **BlockHeader** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AdProofsId, AdProofsRoot, Difficulty, ExtensionHash, ExtensionId, Height, Id, NBits, ParentId, PowSolutions, Size, StateRoot, Timestamp, TransactionsId, TransactionsRoot, Version, Votes
- **BlockTransactions** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: HeaderId, Size, Transactions
- **BlockADProofs** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Digest, HeaderId, ProofBytes, Size
- **Extension** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Digest, HeaderId
- **KeyValueItem** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **CandidateBlock** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AdProofBytes, ExtensionHash, NBits, ParentId, StateRoot, Timestamp, Transactions, TransactionsNumber, Version, Votes
- **PassphraseMatch** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Matched
- **WalletStatus** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: ChangeAddress, Error, IsInitialized, IsUnlocked, WalletHeight
- **InitWallet** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: MnemonicPass, Pass
- **InitWalletResult** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Mnemonic
- **RestoreWallet** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Mnemonic, MnemonicPass, Pass
- **CheckWallet** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Mnemonic, MnemonicPass
- **UnlockWallet** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Pass
- **DeriveKey** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: DerivationPath
- **DeriveKeyResult** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address
- **DeriveNextKeyResult** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, DerivationPath
- **MerkleProof** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Leaf, Levels
- **ProofOfUpcomingTransactions** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: MsgPreimage, TxProofs
- **WorkMessage** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: B, Height, Msg, Pk, Proof
- **Peer** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, LastSeen
- **PeersStatus** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: CurrentNetworkTime, LastIncomingMessage
- **PeerMode** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: FullBlocksSuffix, State, VerifyingTransactions
- **SyncInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, Height, Mode, Status, Version
- **RequestedInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, Checks, Version
- **RequestedInfoByModifierId** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **ConnectedPeer** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, LastMessage, Version
- **ConnectedPeerByModifierId** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **TrackInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: InvalidModifierApproxSize, Received, Requested
- **BlacklistedPeers** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Addresses
- **NodeInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: AppVersion, CurrentTime, Difficulty, IsMining, LaunchTime, Name, Network, Parameters, PeersCount, StateType, UnconfirmedCount
- **Parameters** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: BlockVersion, DataInputCost, Height, InputCost, MaxBlockCost, MaxBlockSize, MinValuePerByte, OutputCost, StorageFeeFactor, TokenAccessCost
- **ErgoTreeObject** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Tree
- **Transactions** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **FeeHistogramBin** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: NTxns, TotalFee
- **FeeHistogram** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **Asset** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Amount, TokenId
- **Registers** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **EmissionInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: MinerReward, Reemitted, TotalCoinsIssued, TotalRemainCoins
- **EmissionScripts** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Emission, Pay2Reemission, Reemission
- **BalancesSnapshot** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Balance, Height
- **AddressValidity** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Address, Error, IsValid
- **ApiError** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Error, Reason
- **Body** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: FromHeight
- **Secrets** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Dht, Dlog
- **Anonymous** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **Requests** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **ScanRequestWalletInteraction** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **ScanWalletInteraction** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **CommitmentHint** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **CommitmentType** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **SecretProvenHint** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **Secrets2** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Dht, Dlog
- **Anonymous2** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **PeerConnectionType** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **NodeInfoStateType** (Enum)
  - Namespace: `Miningcore.Blockchain.Ergo`
- **ApiException** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Headers, StatusCode
  - Methods:
    - `ToString()`
- **ApiException** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo`
  - Properties: Result

## Blockchain / Ergo / Configuration

### File: ErgoDaemonEndpointConfigExtra.cs
- **ErgoDaemonEndpointConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo.Configuration`
  - Properties: ApiKey

### File: ErgoPaymentProcessingConfigExtra.cs
- **ErgoPaymentProcessingConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo.Configuration`
  - Properties: WalletPassword

### File: ErgoPoolConfigExtra.cs
- **ErgoPoolConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Ergo.Configuration`
  - Properties: BtStream

## Blockchain / Equihash

### File: EquihashBlockHeader.cs
- **EquihashBlockHeader** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
  - Methods:
    - `Parse(string hex)`
    - `ReadWrite(BitcoinStream stream)`

### File: EquihashConstants.cs
- **EquihashConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
- **ZOperationStatus** (Enum)
  - Namespace: `Miningcore.Blockchain.Equihash`
- **EquihashCommands** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`

### File: EquihashExtraNonceProvider.cs
- **EquihashExtraNonceProvider** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`

### File: EquihashJob.cs
- **EquihashJob** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
  - Properties: BlockTemplate, Difficulty, JobId
  - Methods:
    - `BuildCoinbase()`
    - `CreateOutputTransaction()`
    - `FoundersAddressToScriptDestination(string address)`
    - `GetFoundersRewardAddress()`
    - `GetJobParams(bool isNew)`
    - `SerializeHeader(uint nTime, string nonce)`

### File: EquihashJobManager.cs
- **EquihashJobManager** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
  - Properties: ChainConfig
  - Methods:
    - `AddressToDestination(string address, BitcoinAddressType? addressType)`
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `GetJobParamsForStratum(bool isNew)`
    - `GetSubscriberData(StratumConnection worker)`
    - `PostChainIdentifyConfigure()`
    - `ValidateAddressAsync(string address, CancellationToken ct)`

### File: EquihashPayoutHandler.cs
- **EquihashPayoutHandler** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
  - Methods:
    - `ConfigureAsync(ClusterConfig cc, PoolConfig pc, CancellationToken ct)`
    - `PayoutAsync(IMiningPool pool, Balance[] balances, CancellationToken ct)`

### File: EquihashPool.cs
- **EquihashPool** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
  - Methods:
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `CreateWorkerContext()`
    - `HashrateFromShares(double shares, double interval)`
    - `InitStatsAsync(CancellationToken ct)`
    - `OnAuthorizeAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest, CancellationToken ct)`
    - `OnNewJobAsync(object jobParams)`
    - `OnSubmitAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest, CancellationToken ct)`
    - `OnSubscribeAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest)`
    - `OnVarDiffUpdateAsync(StratumConnection connection, double newDiff, CancellationToken ct)`
    - `SetupJobManager(CancellationToken ct)`

### File: EquihashStratumMethods.cs
- **EquihashStratumMethods** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`

### File: EquihashUtils.cs
- **EquihashUtils** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash`
  - Methods:
    - `EncodeTarget(double difficulty, EquihashCoinTemplate.EquihashNetworkParams chainConfig)`

## Blockchain / Equihash / DaemonResponses

### File: GetBlockSubsidyResponse.cs
- **ZCashBlockSubsidy** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonResponses`
  - Properties: FundingStreams, Miner
- **FundingStream** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonResponses`
  - Properties: Address, Recipient, Specification, Value, ValueZat

### File: GetBlockTemplateResponse.cs
- **EquihashCoinbaseTransaction** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonResponses`
  - Properties: Data, Fee, FoundersReward, Hash, Required, SigOps
- **EquihashBlockTemplate** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonResponses`
  - Properties: Capabilities, CoinbaseTx, FinalSaplingRootHash, LongPollId, MinTime, Mutable, SigOpLimit, SizeLimit, Subsidy

### File: ZCashAsyncOperationStatus.cs
- **ZCashAsyncOperationStatus** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonResponses`
  - Properties: Error, OperationId, Result, Status

### File: ZCashShieldingResponse.cs
- **ZCashShieldingResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonResponses`
  - Properties: OperationId

## Blockchain / Equihash / Configuration

### File: EquihashPoolConfigExtra.cs
- **EquihashPoolConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.Configuration`
  - Properties: GBTArgs, ZAddress

## Blockchain / Equihash / Custom / Minexcoin

### File: MinexcoinJob.cs
- **MinexcoinJob** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.Custom.Minexcoin`
  - Methods:
    - `CreateOutputTransaction()`

## Blockchain / Equihash / Custom / BitcoinGold

### File: BitcoinGoldJob.cs
- **BitcoinGoldJob** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.Custom.BitcoinGold`
  - Methods:
    - `BuildCoinbase()`
    - `CreateOutputTransaction()`
    - `SerializeHeader(uint nTime, string nonce)`

## Blockchain / Equihash / DaemonRequests

### File: ZSendMany.cs
- **ZSendManyRecipient** (Class)
  - Namespace: `Miningcore.Blockchain.Equihash.DaemonRequests`
  - Properties: Address, Amount, Memo

## Blockchain / Cryptonote

### File: CryptonoteConstants.cs
- **CryptonoteNetworkType** (Enum)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
- **CryptonoteConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
- **CryptonoteCommands** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
- **CryptonoteWalletCommands** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`

### File: CryptonoteJob.cs
- **CryptonoteJob** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
  - Properties: BlockTemplate, PrevHash, RandomXRealm
  - Methods:
    - `HashFunc(string realm, string seedHex, ReadOnlySpan<byte> data, Span<byte> result, ulong height)`
    - `PrepareWorkerJob(CryptonoteWorkerJob workerJob, out string blob, out string target)`

### File: CryptonoteJobManager.cs
- **CryptonoteJobManager** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
  - Properties: BlockchainStats, Blocks
  - Methods:
    - `AreDaemonsConnectedAsync(CancellationToken ct)`
    - `AreDaemonsHealthyAsync(CancellationToken ct)`
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `ConfigureDaemons()`
    - `EnsureDaemonsSynchedAsync(CancellationToken ct)`
    - `PostStartInitAsync(CancellationToken ct)`
    - `PrepareWorkerJob(CryptonoteWorkerJob workerJob, out string blob, out string target)`
    - `SetupJobUpdates(CancellationToken ct)`
    - `UpdateJob(CancellationToken ct, string via = null, string json = null)`
    - `ValidateAddress(string address)`

### File: CryptonotePayoutHandler.cs
- **CryptonotePayoutHandler** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
  - Methods:
    - `AdjustBlockEffort(double effort)`
    - `ClassifyBlocksAsync(IMiningPool pool, Block[] blocks, CancellationToken ct)`
    - `ConfigureAsync(ClusterConfig cc, PoolConfig pc, CancellationToken ct)`
    - `PayoutAsync(IMiningPool pool, Balance[] balances, CancellationToken ct)`

### File: CryptonotePool.cs
- **CryptonotePool** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
  - Methods:
    - `CreateWorkerContext()`
    - `HashrateFromShares(double shares, double interval)`
    - `InitStatsAsync(CancellationToken ct)`
    - `OnVarDiffUpdateAsync(StratumConnection connection, double newDiff, CancellationToken ct)`
    - `SetupJobManager(CancellationToken ct)`

### File: CryptonoteStratumMethods.cs
- **CryptonoteStratumMethods** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`

### File: CryptonoteWorkerContext.cs
- **CryptonoteWorkerContext** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
  - Properties: Miner, Worker
  - Methods:
    - `AddJob(CryptonoteWorkerJob job)`
    - `FindJob(string jobId)`

### File: CryptonoteWorkerJob.cs
- **CryptonoteWorkerJob** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote`
  - Properties: Difficulty, ExtraNonce, Height, Id, SeedHash

## Blockchain / Cryptonote / StratumResponses

### File: CryptonoteLoginResponse.cs
- **CryptonoteJobParams** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.StratumResponses`
  - Properties: Algorithm, Blob, Height, JobId, SeedHash, Target
- **CryptonoteLoginResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.StratumResponses`
  - Properties: Id, Job

### File: CryptonoteResponseBase.cs
- **CryptonoteResponseBase** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.StratumResponses`
  - Properties: Status

## Blockchain / Cryptonote / DaemonResponses

### File: GetAddressResponse.cs
- **GetAddressResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: Address

### File: GetBalanceResponse.cs
- **GetBalanceResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: Balance, UnlockedBalance

### File: GetBlockHeaderResponse.cs
- **BlockHeader** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: Depth, Difficulty, Hash, Height, IsOrphaned, MajorVersion, MinorVersion, Nonce, PreviousBlockhash, Reward, Timestamp
- **GetBlockHeaderResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: BlockHeader, Status

### File: GetBlockTemplateResponse.cs
- **GetBlockTemplateResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: Blob, Difficulty, Height, PreviousBlockhash, ReservedOffset, SeedHash, Status

### File: GetInfoResponse.cs
- **GetInfoResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: AltBlocksCount, Difficulty, GreyPeerlistSize, Height, IncomingConnectionsCount, IsTestnet, NetType, OutgoingConnectionsCount, Status, Target, TargetHeight, TopBlockHash, TransactionCount, TransactionPoolSize, WhitePeerlistSize

### File: SplitIntegratedAddressResponse.cs
- **SplitIntegratedAddressResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: Payment, StandardAddress

### File: SubmitResponse.cs
- **SubmitResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: Status

### File: TransferResponse.cs
- **TransferResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: DoNotRelay, Fee, Status, TxBlob, TxHash, TxKey

### File: TransferSplitResponse.cs
- **TransferSplitResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonResponses`
  - Properties: FeeList, Status, TxHashList

## Blockchain / Cryptonote / Configuration

### File: CryptonoteDaemonEndpointConfigExtra.cs
- **CryptonoteDaemonEndpointConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.Configuration`
  - Properties: ZmqBlockNotifySocket, ZmqBlockNotifyTopic

### File: CryptonotePoolConfigExtra.cs
- **CryptonotePoolConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.Configuration`
  - Properties: BtStream, RandomXFlagsAdd, RandomXFlagsOverride, RandomXRealm, RandomXVMCount

### File: CryptonotePoolPaymentProcessingConfigExtra.cs
- **CryptonotePoolPaymentProcessingConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.Configuration`
  - Properties: MinimumPaymentToPaymentId

## Blockchain / Cryptonote / DaemonRequests

### File: GetBlockHeaderByHashRequest.cs
- **GetBlockHeaderByHashRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonRequests`
  - Properties: Hash

### File: GetBlockHeaderByHeightRequest.cs
- **GetBlockHeaderByHeightRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonRequests`
  - Properties: Height

### File: GetBlockTemplateRequest.cs
- **GetBlockTemplateRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonRequests`
  - Properties: ReserveSize, WalletAddress

### File: TransferRequest.cs
- **TransferDestination** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonRequests`
  - Properties: Address, Amount
- **TransferRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.DaemonRequests`
  - Properties: Destinations, GetTxHex, GetTxKey, Mixin, PaymentId, Priority, RingSize, UnlockTime

## Blockchain / Cryptonote / StratumRequests

### File: CryptonoteGetJobRequest.cs
- **CryptonoteGetJobRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.StratumRequests`
  - Properties: WorkerId

### File: CryptonoteLoginRequest.cs
- **CryptonoteLoginRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.StratumRequests`
  - Properties: Login, Password, UserAgent

### File: CryptonoteSubmitShareRequest.cs
- **CryptonoteSubmitShareRequest** (Class)
  - Namespace: `Miningcore.Blockchain.Cryptonote.StratumRequests`
  - Properties: Hash, JobId, Nonce, WorkerId

## Blockchain / Bitcoin

### File: BitcoinConstants.cs
- **BitcoinAddressType** (Enum)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
- **BitcoinTransactionCategory** (Enum)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
- **BitcoinConstants** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
- **BitcoinRPCErrorCode** (Enum)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
- **BitcoinCommands** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`

### File: BitcoinExtraNonceProvider.cs
- **BitcoinExtraNonceProvider** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`

### File: BitcoinJob.cs
- **BitcoinJob** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Properties: BlockTemplate, Difficulty, JobId
  - Methods:
    - `AppendCoinbaseFinal(BitcoinStream bs)`
    - `BuildCoinbase()`
    - `BuildMerkleBranches()`
    - `BuildRawTransactionBuffer()`
    - `CreateFounderOutputs(Transaction tx, Money reward)`
    - `CreateMasternodeOutputs(Transaction tx, Money reward)`
    - `CreateMinerFundOutputs(Transaction tx, Money reward)`
    - `CreateOutputTransaction()`
    - `CreatePayeeOutput(Transaction tx, Money reward)`
    - `GenerateScriptSigInitial()`
    - `GetJobParams(bool isNew)`
    - `RegisterSubmit(string extraNonce1, string extraNonce2, string nTime, string nonce)`
    - `SerializeBlock(byte[] header, byte[] coinbase)`
    - `SerializeCoinbase(string extraNonce1, string extraNonce2)`
    - `SerializeHeader(Span<byte> coinbaseHash, uint nTime, uint nonce, uint? versionMask, uint? versionBits)`
    - `SerializeOutputTransaction(Transaction tx)`

### File: BitcoinJobManager.cs
- **BitcoinJobManager** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Methods:
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `GetBlockTemplateAsync(CancellationToken ct)`
    - `GetBlockTemplateFromJson(string json)`
    - `GetBlockTemplateParams()`
    - `GetJobParamsForStratum(bool isNew)`
    - `GetSubscriberData(StratumConnection worker)`
    - `PostChainIdentifyConfigure()`

### File: BitcoinJobManagerBase.cs
- **BitcoinJobManagerBase** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Properties: BlockchainStats, Jobs
  - Methods:
    - `AddressToDestination(string address, BitcoinAddressType? addressType)`
    - `AreDaemonsConnectedAsync(CancellationToken ct)`
    - `AreDaemonsConnectedLegacyAsync(CancellationToken ct)`
    - `AreDaemonsHealthyAsync(CancellationToken ct)`
    - `AreDaemonsHealthyLegacyAsync(CancellationToken ct)`
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `ConfigureDaemons()`
    - `EnsureDaemonsSynchedAsync(CancellationToken ct)`
    - `GetBlockTemplateParams()`
    - `GetJobParamsForStratum(bool isNew)`
    - `PostChainIdentifyConfigure()`
    - `PostStartInitAsync(CancellationToken ct)`
    - `SetupCrypto()`
    - `SetupJobUpdates(CancellationToken ct)`
    - `ShowDaemonSyncProgressAsync(CancellationToken ct)`
    - `ShowDaemonSyncProgressLegacyAsync(CancellationToken ct)`
    - `SubmitBlockAsync(Share share, string blockHex, CancellationToken ct)`
    - `SubmitResult(bool Accepted, string CoinbaseTx)`
    - `ValidateAddressAsync(string address, CancellationToken ct)`

### File: BitcoinPayoutHandler.cs
- **BitcoinPayoutHandler** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Methods:
    - `AdjustBlockEffort(double effort)`
    - `ClassifyBlocksAsync(IMiningPool pool, Block[] blocks, CancellationToken ct)`
    - `ConfigureAsync(ClusterConfig cc, PoolConfig pc, CancellationToken ct)`
    - `PayoutAsync(IMiningPool pool, Balance[] balances, CancellationToken ct)`

### File: BitcoinPool.cs
- **BitcoinPool** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Methods:
    - `Configure(PoolConfig pc, ClusterConfig cc)`
    - `CreateWorkerContext()`
    - `HashrateFromShares(double shares, double interval)`
    - `InitStatsAsync(CancellationToken ct)`
    - `OnAuthorizeAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest, CancellationToken ct)`
    - `OnNewJobAsync(object jobParams)`
    - `OnSubmitAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest, CancellationToken ct)`
    - `OnSubscribeAsync(StratumConnection connection, Timestamped<JsonRpcRequest> tsRequest)`
    - `OnVarDiffUpdateAsync(StratumConnection connection, double newDiff, CancellationToken ct)`
    - `SetupJobManager(CancellationToken ct)`

### File: BitcoinStratumExtensions.cs
- **BitcoinStratumExtensions** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`

### File: BitcoinStratumMethods.cs
- **BitcoinStratumMethods** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`

### File: BitcoinUtils.cs
- **BitcoinUtils** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Methods:
    - `AddressToDestination(string address, Network expectedNetwork)`
    - `BCashAddressToDestination(string address, Network expectedNetwork)`
    - `BechSegwitAddressToDestination(string address, Network expectedNetwork)`

### File: BitcoinWorkerContext.cs
- **BitcoinWorkerContext** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin`
  - Properties: ExtraNonce1, Miner, Worker

## Blockchain / Bitcoin / DaemonResponses

### File: Founder.cs
- **Founder** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Amount, Payee, Script
- **FounderBlockTemplateExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Founder, FounderPaymentsStarted

### File: GetAddressInfoResponse.cs
- **AddressInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Address, IsChange, IsMine, IsScript, IsWatchOnly, IsWitness, ScriptPubKey

### File: GetBlockResponse.cs
- **Block** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Bits, Confirmations, Difficulty, Hash, Height, Nonce, PreviousBlockhash, Size, Time, Transactions, Version, Weight

### File: GetBlockTemplateResponse.cs
- **BitcoinBlockTransaction** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Data, Fee, Hash, TxId
- **CoinbaseAux** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Flags
- **BlockTemplate** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Bits, CoinbaseAux, CoinbaseValue, CurTime, DefaultWitnessCommitment, Extra, Height, NonceRange, PreviousBlockhash, Target, Transactions, Version

### File: GetBlockchainInfoResponse.cs
- **BlockchainInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: BestBlockHash, Blocks, Chain, Difficulty, Headers, MedianTime, Pruned, VerificationProgress

### File: GetInfoResponse.cs
- **DaemonInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Balance, Blocks, Connections, Difficulty, ProtocolVersion, Testnet, Version, WalletVersion

### File: GetMiningInfoResponse.cs
- **MiningInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Blocks, Chain, CurrentBlockSize, CurrentBlockWeight, Difficulty, NetworkHashps

### File: GetNetworkInfoResponse.cs
- **NetworkInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Connections, LocalRelay, NetworkActive, ProtocolVersion, SubVersion, Version

### File: GetPeerInfoResponse.cs
- **PeerInfo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Addr, BanScore, Blocks, ConnTime, Id, StartingHeight, SubVer, TimeOffset, Version

### File: GetTransactionResponse.cs
- **TransactionDetails** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Address, Amount, Category, Label, Vout
- **Transaction** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Amount, Bip125Replaceable, BlockHash, BlockIndex, BlockTime, Confirmations, Details, Generated, Time, TimeReceived, TxId, WalletConflicts

### File: Masternode.cs
- **Masternode** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Amount, Payee, Script
- **SuperBlock** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Amount, Payee
- **MasterNodeBlockTemplateExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: CoinbasePayload, EnforceMasternodePayments, Extra, Masternode, MasternodePayments, MasternodePaymentsEnforced, MasternodePaymentsStarted, SuperBlocks, SuperblocksEnabled, SuperblocksStarted

### File: MinerFund.cs
- **MinerFundTemplateExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Addresses, MinimumValue

### File: Payee.cs
- **PayeeBlockTemplateExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Payee

### File: Utxo.cs
- **Utxo** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Address, Amount, Confirmations, ScriptPubKey, Spendable, TxId, Vout

### File: ValidateAddressResponse.cs
- **ValidateAddressResponse** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.DaemonResponses`
  - Properties: Address, IsMine, IsScript, IsValid, IsWatchOnly, PubKey, ScriptPubKey

## Blockchain / Bitcoin / Configuration

### File: BitcoinDaemonEndpointConfigExtra.cs
- **BitcoinDaemonEndpointConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.Configuration`
  - Properties: ZmqBlockNotifySocket, ZmqBlockNotifyTopic

### File: BitcoinPoolConfigExtra.cs
- **BitcoinPoolConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.Configuration`
  - Properties: AddressType, BtStream, CoinbaseTxComment, GBTArgs, HasBrokenSendMany

### File: BitcoinPoolPaymentProcessingConfigExtra.cs
- **BitcoinPoolPaymentProcessingConfigExtra** (Class)
  - Namespace: `Miningcore.Blockchain.Bitcoin.Configuration`
  - Properties: MinersPayTxFees, WalletPassword

## Stratum

### File: StratumConnection.cs
- **StratumConnection** (Class)
  - Namespace: `Miningcore.Stratum`
  - Properties: ConnectionId, IsAlive, LocalEndpoint, RemoteEndpoint
  - Methods:
    - `Disconnect()`
    - `RespondErrorAsync(StratumError code, string message, object id, object result = null)`

### File: StratumError.cs
- **StratumError** (Enum)
  - Namespace: `Miningcore.Stratum`
- **StratumException** (Class)
  - Namespace: `Miningcore.Stratum`
  - Properties: Code

### File: StratumServer.cs
- **StratumServer** (Class)
  - Namespace: `Miningcore.Stratum`
  - Methods:
    - `Disconnect(StratumConnection connection)`
    - `OnConnect(StratumConnection connection, IPEndPoint portItem1)`
    - `OnConnectionComplete(StratumConnection connection)`
    - `OnConnectionError(StratumConnection connection, Exception ex)`
    - `OnRequestAsync(StratumConnection connection, JsonRpcRequest request, CancellationToken ct)`
    - `OnRequestAsync(StratumConnection connection, Timestamped<JsonRpcRequest> request, CancellationToken ct)`
    - `PublishTelemetry(TelemetryCategory cat, TimeSpan elapsed, bool? success = null, int? total = null)`
    - `PublishTelemetry(TelemetryCategory cat, string info, TimeSpan elapsed, bool? success = null, int? total = null)`
    - `RegisterConnection(StratumConnection connection)`
    - `RunAsync(CancellationToken ct, params StratumEndpoint[] endpoints)`
    - `UnregisterConnection(StratumConnection connection)`

# Directory: src/Miningcore.Tests

## Root

### File: ModuleInitializer.cs
- **ModuleInitializer** (Class)
  - Namespace: `Miningcore.Tests`
  - Methods:
    - `Initialize()`

### File: TestBase.cs
- **TestBase** (Class)
  - Namespace: `Miningcore.Tests`

## Benchmarks

### File: BenchmarkRunner.cs
- **Benchmarks** (Class)
  - Namespace: `Miningcore.Tests.Benchmarks`
  - Methods:
    - `Run_Benchmarks()`

## Benchmarks / Stratum

### File: StratumConnectionBenchmarks.cs
- **StratumConnectionBenchmarks** (Class)
  - Namespace: `Miningcore.Tests.Benchmarks.Stratum`
  - Methods:
    - `ProcessRequest_Handle_Valid_Request()`
    - `Setup()`

## Util

### File: Globals.cs
- **Globals** (Class)
  - Namespace: `Miningcore.Tests.Util`

### File: MockMasterClock.cs
- **MockMasterClock** (Class)
  - Namespace: `Miningcore.Tests.Util`
  - Properties: CurrentTime
  - Methods:
    - `FromTicks(long value)`

### File: PrivateObjectPrivateType.cs
- **PrivateObject** (Class)
  - Namespace: `Microsoft.VisualStudio.TestTools.UnitTesting`
  - Methods:
    - `Equals(object obj)`
    - `GetArrayElement(string name, BindingFlags bindingFlags, params int[] indices)`
    - `GetArrayElement(string name, params int[] indices)`
    - `GetField(string name)`
    - `GetField(string name, BindingFlags bindingFlags)`
    - `GetFieldOrProperty(string name)`
    - `GetFieldOrProperty(string name, BindingFlags bindingFlags)`
    - `GetHashCode()`
    - `GetProperty(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args)`
    - `GetProperty(string name, BindingFlags bindingFlags, params object[] args)`
    - `GetProperty(string name, Type[] parameterTypes, object[] args)`
    - `GetProperty(string name, params object[] args)`
    - `Invoke(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args)`
    - `Invoke(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args, CultureInfo culture)`
    - `Invoke(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args, CultureInfo culture, Type[] typeArguments)`
    - `Invoke(string name, BindingFlags bindingFlags, object[] args, CultureInfo culture)`
    - `Invoke(string name, BindingFlags bindingFlags, params object[] args)`
    - `Invoke(string name, Type[] parameterTypes, object[] args)`
    - `Invoke(string name, Type[] parameterTypes, object[] args, CultureInfo culture)`
    - `Invoke(string name, Type[] parameterTypes, object[] args, Type[] typeArguments)`
    - `Invoke(string name, object[] args, CultureInfo culture)`
    - `Invoke(string name, params object[] args)`
    - `SetArrayElement(string name, BindingFlags bindingFlags, object value, params int[] indices)`
    - `SetArrayElement(string name, object value, params int[] indices)`
    - `SetField(string name, BindingFlags bindingFlags, object value)`
    - `SetField(string name, object value)`
    - `SetFieldOrProperty(string name, BindingFlags bindingFlags, object value)`
    - `SetFieldOrProperty(string name, object value)`
    - `SetProperty(string name, BindingFlags bindingFlags, object value, Type[] parameterTypes, object[] args)`
    - `SetProperty(string name, BindingFlags bindingFlags, object value, params object[] args)`
    - `SetProperty(string name, Type[] parameterTypes, object value, object[] args)`
    - `SetProperty(string name, object value, params object[] args)`
- **PrivateType** (Class)
  - Namespace: `Microsoft.VisualStudio.TestTools.UnitTesting`
  - Methods:
    - `GetStaticArrayElement(string name, BindingFlags bindingFlags, params int[] indices)`
    - `GetStaticArrayElement(string name, params int[] indices)`
    - `GetStaticField(string name)`
    - `GetStaticField(string name, BindingFlags bindingFlags)`
    - `GetStaticFieldOrProperty(string name)`
    - `GetStaticFieldOrProperty(string name, BindingFlags bindingFlags)`
    - `GetStaticProperty(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args)`
    - `GetStaticProperty(string name, BindingFlags bindingFlags, params object[] args)`
    - `GetStaticProperty(string name, params object[] args)`
    - `InvokeStatic(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args)`
    - `InvokeStatic(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args, CultureInfo culture)`
    - `InvokeStatic(string name, BindingFlags bindingFlags, Type[] parameterTypes, object[] args, CultureInfo culture, Type[] typeArguments)`
    - `InvokeStatic(string name, BindingFlags bindingFlags, object[] args, CultureInfo culture)`
    - `InvokeStatic(string name, BindingFlags bindingFlags, params object[] args)`
    - `InvokeStatic(string name, Type[] parameterTypes, object[] args)`
    - `InvokeStatic(string name, Type[] parameterTypes, object[] args, CultureInfo culture)`
    - `InvokeStatic(string name, Type[] parameterTypes, object[] args, Type[] typeArguments)`
    - `InvokeStatic(string name, object[] args, CultureInfo culture)`
    - `InvokeStatic(string name, params object[] args)`
    - `SetStaticArrayElement(string name, BindingFlags bindingFlags, object value, params int[] indices)`
    - `SetStaticArrayElement(string name, object value, params int[] indices)`
    - `SetStaticField(string name, BindingFlags bindingFlags, object value)`
    - `SetStaticField(string name, object value)`
    - `SetStaticFieldOrProperty(string name, BindingFlags bindingFlags, object value)`
    - `SetStaticFieldOrProperty(string name, object value)`
    - `SetStaticProperty(string name, BindingFlags bindingFlags, object value, Type[] parameterTypes, object[] args)`
    - `SetStaticProperty(string name, BindingFlags bindingFlags, object value, params object[] args)`
    - `SetStaticProperty(string name, object value, Type[] parameterTypes, object[] args)`
    - `SetStaticProperty(string name, object value, params object[] args)`
- **RuntimeTypeHelper** (Class)
  - Namespace: `Microsoft.VisualStudio.TestTools.UnitTesting`

## Coins

### File: CoinTemplateValidationTest.cs
- **CoinTemplateValidationTest** (Class)
  - Namespace: `Miningcore.Tests.Coins`
  - Methods:
    - `Validate_Coin_Templates()`

## Extensions

### File: SerializationExtensionsTests.cs
- **SerializationExtensionsTests** (Class)
  - Namespace: `Miningcore.Tests.Extensions`
  - Properties: Bar, Baz, Extra
  - Methods:
    - `SafeExtensionData_Double_Wrapped()`
    - `SafeExtensionData_Embedded()`
    - `SafeExtensionData_Empty()`
    - `SafeExtensionData_Triple_Wrapped()`
    - `SafeExtensionData_Wrapped()`
- **Foo** (Class)
  - Namespace: `Miningcore.Tests.Extensions`
  - Properties: Bar, Extra
- **Empty** (Class)
  - Namespace: `Miningcore.Tests.Extensions`
- **Simple** (Class)
  - Namespace: `Miningcore.Tests.Extensions`
  - Properties: Baz
- **Wrapped** (Class)
  - Namespace: `Miningcore.Tests.Extensions`
  - Properties: Baz

## Banning

### File: IntegratedBanManagerTests.cs
- **IntegratedBanManagerTests** (Class)
  - Namespace: `Miningcore.Tests.Banning`
  - Methods:
    - `Ban_Valid_Address()`
    - `Dont_Ban_Loopback()`
    - `Throw_Invalid_Duration()`

## Crypto

### File: CryptonightTests.cs
- **CryptonightTests** (Class)
  - Namespace: `Miningcore.Tests.Crypto`
  - Methods:
    - `Argon_Hash_CHUKWA()`
    - `Argon_Hash_CHUKWA_V2()`
    - `Argon_Hash_WRKZ()`
    - `Crytonight_Context_Alloc()`
    - `Crytonight_Hash_CN_0()`
    - `Crytonight_Hash_CN_1()`
    - `Crytonight_Hash_CN_2()`
    - `Crytonight_Hash_CN_CCX()`
    - `Crytonight_Hash_CN_DOUBLE()`
    - `Crytonight_Hash_CN_FAST()`
    - `Crytonight_Hash_CN_GPU()`
    - `Crytonight_Hash_CN_HALF()`
    - `Crytonight_Hash_CN_HEAVY_0()`
    - `Crytonight_Hash_CN_HEAVY_TUBE()`
    - `Crytonight_Hash_CN_HEAVY_XHV()`
    - `Crytonight_Hash_CN_LITE_0()`
    - `Crytonight_Hash_CN_LITE_1()`
    - `Crytonight_Hash_CN_PICO_0()`
    - `Crytonight_Hash_CN_R()`
    - `Crytonight_Hash_CN_RTO()`
    - `Crytonight_Hash_CN_RWZ()`
    - `Crytonight_Hash_CN_XAO()`
    - `Crytonight_Hash_CN_ZLS()`
    - `Crytonight_Hash_GHOSTRIDER()`

### File: CrytonoteTests.cs
- **CrytonoteTests** (Class)
  - Namespace: `Miningcore.Tests.Crypto`
  - Methods:
    - `Cryptonote_CryptonightHashFast()`
    - `Cryptonote_DecodeAddress_Should_Throw_On_Null_Or_Empty_Argument()`
    - `Crytonote_ConvertBlob()`
    - `Crytonote_DecodeAddress()`
    - `Crytonote_DecodeIntegratedAddress()`
    - `Crytonote_DecodeSubAddress()`

### File: HashingTests.cs
- **HashingTests** (Class)
  - Namespace: `Miningcore.Tests.Crypto`
  - Methods:
    - `Blake2b_Hash()`
    - `Blake2b_Hash_Empty()`
    - `Blake2s_Hash()`
    - `Blake2s_Hash_Empty()`
    - `Blake_Hash()`
    - `DigestReverser_Hash()`
    - `DummyHasher_Should_Always_Throw()`
    - `EquihashVerifier_Should_Not_Verify_Fake_Solution()`
    - `EquihashVerifier_Should_Not_Verify_Invalid_Solution()`
    - `EquihashVerifier_Should_Verify_Success()`
    - `Ghostrider_Hash()`
    - `GroestlMyriad_Hash()`
    - `Groestl_Hash()`
    - `Heavy_Hash()`
    - `Hmq17_Hash()`
    - `Kezzak_Hash()`
    - `Lyra2Rev2_Hash()`
    - `Lyra2Rev2_Hash_Should_Throw_On_Short_Input()`
    - `Lyra2Rev3_Hash()`
    - `Lyra2Rev3_Hash_Should_Throw_On_Short_Input()`
    - `NeoScrypt_Hash()`
    - `Phi_Hash()`
    - `Qubit_Hash()`
    - `ScryptN_Hash()`
    - `Scrypt_Hash()`
    - `Sha256Csm_Hash()`
    - `Sha256DT_Hash()`
    - `Sha256D_Hash()`
    - `Sha256S_Hash()`
    - `Sha3_256_Hash()`
    - `Sha3_256d_Hash()`
    - `Sha3_512_Hash()`
    - `Sha3_512d_Hash()`
    - `Sha512256D_Hash()`
    - `Skein_Hash()`
    - `X11_Hash()`
    - `X13_BCD_Hash()`
    - `X13_Hash()`
    - `X16RV2_Hash()`
    - `X16R_Hash()`
    - `X16S_Hash()`
    - `X17_Hash()`
    - `X21S_Hash()`
    - `X22I_Hash()`

### File: MerkleTreeTests.cs
- **MerkleTreeTests** (Class)
  - Namespace: `Miningcore.Tests.Crypto`
  - Methods:
    - `MerkleTree_100HashesTest_Branches()`
    - `MerkleTree_99HashesTest_Branches()`
    - `MerkleTree_SimpleTest_Branches()`

### File: RandomARQTests.cs
- **RandomARQTests** (Class)
  - Namespace: `Miningcore.Tests.Crypto`
  - Methods:
    - `CalculateHashFast()`
    - `CalculateHashSlow()`
    - `CreateAndDeleteSeed()`

### File: RandomXTests.cs
- **RandomXTests** (Class)
  - Namespace: `Miningcore.Tests.Crypto`
  - Methods:
    - `CalculateHashFast()`
    - `CalculateHashSlow()`
    - `CreateAndDeleteSeed()`

## Blockchain / Bitcoin

### File: BitcoinJobTests.cs
- **BitcoinJobTests** (Class)
  - Namespace: `Miningcore.Tests.Blockchain.Bitcoin`
  - Methods:
    - `Process_Duplicate_Submission()`
    - `Process_Invalid_Nonce()`
    - `Process_Invalid_Time()`
    - `Process_Valid_Block()`

## Stratum

### File: StratumConnectionTests.cs
- **StratumConnectionTests** (Class)
  - Namespace: `Miningcore.Tests.Stratum`
  - Methods:
    - `ProcessRequest_Handle_Valid_Request()`
    - `ProcessRequest_Honor_CancellationToken()`
    - `ProcessRequest_Throw_On_Unparseable_Request()`

# External Dependencies and Integrations

## NuGet Packages
- **Bootstrapping & DI:** Autofac, Autofac.Extensions.DependencyInjection
- **API:** AspNetCoreRateLimit, NSwag.AspNetCore, prometheus-net.AspNetCore
- **Persistence:** Npgsql (PostgreSQL), Dapper
- **Blockchain:** NBitcoin, NBitcoin.Altcoins, NBitcoin.Zcash
- **Messaging:** System.Reactive (Rx)
- **Logging:** NLog, NLog.Extensions.Hosting
- **Mapping & Validation:** AutoMapper, FluentValidation
- **Utilities:** MailKit, McMaster.Extensions.CommandLineUtils, Microsoft.IO.RecyclableMemoryStream, Newtonsoft.Json, Polly, protobuf-net

## Local Libraries (libs/)
- **WebSocketManager.dll**
- **WebSocketManager.Common.dll**
- **ZeroMQ.dll**

## Native Libraries (P/Invoke)
- **libcryptonight**
- **libcryptonote**
- **libethhash**
- **libkawpow**
- **libmultihash**
- **librandomarq**
- **librandomx**
- **libzmq**

# Models and Data Structures
Key data models are primarily located in:
- `src/Miningcore/Persistence/Model/` (Domain Models)
- `src/Miningcore/Persistence/Postgres/Entities/` (Database Entities)
- `src/Miningcore/Api/Responses/` (API Transfer Objects)
- `src/Miningcore/Blockchain/Share.cs` (Share Data)

# Conclusion
This document provides a detailed inventory of the Miningcore codebase as of May 2026. Every class, method, and property has been scanned and documented to facilitate a smooth migration to .NET 8.

gemini --resume 3043cd92-c6ed-4a0c-a5b4-7f89afa19131  

opencode -s ses_1a100f23bffejQymvTiKEHxQ9c
