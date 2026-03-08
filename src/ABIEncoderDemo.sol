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
}