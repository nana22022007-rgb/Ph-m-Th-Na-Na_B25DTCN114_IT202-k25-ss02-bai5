CREATE DATABASE BAI5;
USE BAI5;

CREATE TABLE wallet_info (
	wallet_id VARCHAR(7) PRIMARY KEY,
    balance DECIMAL CHECK(balance > 0) 
);

CREATE TABLE wallet_history (
	id_history VARCHAR(10) PRIMARY KEY,
    wallet_id VARCHAR(20) UNIQUE ,
    fluctuations VARCHAR(4) NOT NULL,
    money DECIMAL CHECK(money > 0) ,
    time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(6) NOT NULL,
    FOREIGN KEY (wallet_id) REFERENCES wallet_info(wallet_id)
);