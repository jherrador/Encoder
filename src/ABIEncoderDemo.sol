// SPD-License-Identifier: minutes
pragma solidity 0.8.30;

/// @title ABIEncoderDemo
/// @author Javier Herrador
/// @dev This smart contract shows different uses sof abi.encodePacked in DeFi protocols;
contract ABIEncoderDemo {
    // Events to show the codification
    event DataEncoded(bytes32 indexed hash, bytes encodedData);
    event PoolIdentifierCreated(bytes32 indexed poolId, address token, uint256 rate);
    event UserPositionEncoded(bytes32 indexed positionId, address user, uint256 amount);

    /// @dev This function encodes the pool parameters
    /// @param tokenA_ first pool token
    /// @param tokenB_ second pool token
    /// @param fee_ pool fee
    /// @return poolId Identifier (unique for this pool)
    function createPoolIdentifier(address tokenA_, address tokenB_, uint24 fee_) external pure returns(bytes32 poolId){
        // Tokens ordering
        (address token0, address token1) = tokenA_ < tokenB_ ? (tokenA_, tokenB_) : (tokenB_, tokenA_);
        
        poolId = keccak256(abi.encodePacked(token0, token1, fee_));
    }

    /// @dev Encodes data for a trading position
    /// @param user_ User addres
    /// @param tokenIn_ Address input token
    /// @param tokenOut_ Address output token
    /// @param amountIn_ Input amount
    /// @param minAmountOut_ Minimum output amount
    /// @param deadline_ Maximum deadline before revert the transaction
    /// @return positionId Position identifier
    /// @return encodedData Encoded position data
    function encodeTradingPosition(address user_, address tokenIn_, address tokenOut_, uint256 amountIn_, uint256 minAmountOut_, uint256 deadline_) external pure returns(bytes32 positionId, bytes memory encodedData){
        // Encode the position data
        encodedData = abi.encodePacked(user_, tokenIn_, tokenOut_, amountIn_, minAmountOut_, deadline_);
        
        // Create a unique identifier for the position
        positionId = keccak256(encodedData);
    }

    /// @dev Encodes parameters for a swap on a DEX
    /// @param path_ Array of tokens for this swap
    /// @param amount_ Array of amount
    /// @param deadline_ Transaction deadline
    /// @return swapData Encoded swap data
    function encodeSwapData(address[] calldata path_, uint256[] calldata amount_, uint256 deadline_) external pure returns(bytes memory swapData){
        require(path_.length == amount_.length, "Array length mismatch");

        // Encode the path
        bytes memory pathData;
        for(uint i=0; i< path_.length; i++){
            pathData = abi.encodePacked(pathData, path_[i]);
        }

        // Encode the amounts
        bytes memory amountData;
        for(uint i=0; i< amount_.length; i++){
            amountData = abi.encodePacked(pathData, amount_[i]);
        }

        // Combine everything
        swapData = abi.encodePacked(pathData, amountData, deadline_);
    }

    /// @dev Encodes data for a limit order
    /// @param maker_ Maker address
    /// @param taker_ Taker address
    /// @param tokenIn_ Input token address
    /// @param tokenOut_ Output token address
    /// @param amountIn_ Input amount
    /// @param amountOut_ Output amount
    /// @param nonce_ Unique nonce
    /// @return orderHash Order hash
    /// @return orderData Encoded Order data
    function encodeLimitOrder(address maker_, address taker_, address tokenIn_, address tokenOut_, uint256 amountIn_, uint256 amountOut_, uint256 nonce_) external pure returns(bytes32 orderHash, bytes memory orderData){
        // Encode the order data
        orderData = abi.encodePacked(maker_, taker_, tokenIn_, tokenOut_, amountIn_, amountOut_, nonce_, "LIMIT_ORDER_V1");

        // Create the order hash
        orderHash = keccak256(orderData);
    }

    /// @dev Encodes data for a yield farming position
    /// @param user_ User Address
    /// @param poolId_ Pool identifier
    /// @param amount_ Staked Amount
    /// @param startTime_ Position starting time
    /// @return yieldPositionId Encoded Yield position identifier
    function encodeYieldPosition(address user_, bytes32 poolId_, uint256 amount_, uint256 startTime_) external pure returns (bytes32 yieldPositionId){
        yieldPositionId = keccak256(abi.encodePacked(user_, poolId_, amount_, startTime_, "YIELD_POSITION"));
    }
}