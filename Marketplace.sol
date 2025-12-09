//Licencia
// SPDX-License-Identifier: LGPL-3.0-only

//Version
pragma solidity 0.8.30;

import "./interfaces/IToken.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract Marketplace {

    struct Product {
        uint256 id;
        string name;
        uint256 price;
        address payable seller;
    }

    uint256 constant REWARD_AMOUNT = 0.5 *10**18;
    mapping(uint256 => Product) public productById;
    mapping(address => uint256[]) public userHistory;
    uint256 public totalProducts = 0;
    address token;
    constructor(address token_) {
        token = token_;
    }

    event addProductEvent(address indexed vendor, uint256 price, string name, uint256 indexed id);
    event ProductBoughtEvent(address indexed buyer, uint256 price, uint256 indexed id);

    function addProduct(string calldata name_, uint256 price_) public {
        require(price_ > 0, "00");//The price must be > 0
        productById[totalProducts] = Product({
            id: totalProducts,
            name: name_,
            price: price_,
            seller: payable(msg.sender)
        });
        totalProducts++;
        emit addProductEvent(msg.sender, price_, name_, totalProducts);
    }

    function buyProduct(uint256 id_) public payable {
        require(id_ < totalProducts, "03");//Product does not exists.
        Product memory product = getProduct(id_);
        require(msg.sender != product.seller, "04");//Seller cannot by own product

        uint256 finalPrice = calculateDiscount(msg.sender, product.price);
        require(finalPrice == msg.value, "01");

        (bool success, ) = payable(product.seller).call{value: msg.value}("");
        require(success,"02"); //Look at the error's documentation
        IToken(token).mint(msg.sender, REWARD_AMOUNT);
        userHistory[msg.sender].push(id_);
        emit ProductBoughtEvent(msg.sender, product.price, id_);
    }

    function getProduct(uint256 id_) view public returns(Product memory) {
        return productById[id_];
    }

    function calculateDiscount(address buyer, uint256 basePrice) internal view returns(uint256) {
        uint256 balance = IERC20(token).balanceOf(buyer);

        uint256 discount = 0;
        if(balance >= 100 ether){
            discount = 20;
        } else if (balance >= 50 ether) {
            discount = 10;
        } else if(balance >=10) {
            discount = 5;
        }

        uint256 discountedPrice = basePrice - (basePrice * discount / 100);
        return discountedPrice;

    }
 }