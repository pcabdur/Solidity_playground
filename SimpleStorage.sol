// SPDX-License-Identifier: MIT
pragma solidity ^0.8.8;
contract SimpleStorage{
    uint104  favnum; // to see that or get to see that number we change that to public 

    struct People{
        uint256 fav;
        string name;
    }

    // in here we saying string name is mapped to unit256 
    mapping ( string => uint256)public nameTofav;
    People[] public people;
    function store(uint104 _favnum)public {
        favnum=_favnum;
        
    }
    function ret() public view returns ( uint104){
        return favnum;
    }
    //calldata,memory,Storage
    // so why do we need that thing in function to be calldata or memory why not storafe why because 
    // ita this solidity make us to code optimise i mean likewe need to code if that variable is not
    // used in any wher we need to give that a temp variable as memory or call daata to reduce gas price bruh


    function addper(string memory _name, uint256 _favnum) public {
        people.push(People( _favnum,_name));
        nameTofav[_name]=_favnum;
    }
}