CREATE DATABASE IF NOT EXISTS BANKING_CUSTOMER;
USE BANKING_CUSTOMER;
CREATE TABLE BRANCH ( 
                     BRANCH_ID      INT AUTO_INCREMENT PRIMARY KEY ,
                     BRANCH_NAME    VARCHAR(50) NOT NULL ,
                     IFSC_CODE      CHAR(11) NOT NULL UNIQUE,
                     CITY           VARCHAR(50) NOT NULL,
                     STATE          VARCHAR(50) NOT NULL,
                     PHONE_NO       VARCHAR(15)
				    );
CREATE TABLE CUSTOMER (
					   CUSTOMER_ID       INT AUTO_INCREMENT PRIMARY KEY,
					   FIRST_NAME        VARCHAR(50) NOT NULL,
                       LAST_NAME         VARCHAR(50) NOT NULL,
                       DATE_OF_BIRTH     DATE NOT NULL,
                       GENDER            ENUM('M','F','O') NOT NULL,
                       EMAIL             VARCHAR(100) UNIQUE,
					   PHONE_NO          VARCHAR(15) NOT NULL,
                       ADDRESS           VARCHAR(200),
					   CITY              VARCHAR(50),
                       PAN_NO            CHAR(10) UNIQUE,
                       KYC_STATUS        ENUM('PENDING','VERIFIED','REJECTED') DEFAULT 'PENDING'
					);
CREATE TABLE ACCOUNT (
                       ACCOUNT_ID      INT AUTO_INCREMENT PRIMARY KEY,
                       ACCOUNT_NO      CHAR(12) NOT NULL UNIQUE,
                       CUSTOMER_ID     INT NOT NULL,
                       BRANCH_ID       INT NOT NULL,
                       ACCOUNT_TYPE    ENUM('SAVINGS','CURRENT') NOT NULL,
                       BALANCE         DECIMAL(15,2) NOT NULL DEFAULT 0,
                       STATUS          ENUM('ACTIVE','FROZEN','CLOSED') DEFAULT 'ACTIVE',
                       OPENED_ON       DATE NOT NULL DEFAULT (CURRENT_DATE),
                       CONSTRAINT      CHK_BALANCE CHECK (BALANCE >= 0),
                       FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMER(CUSTOMER_ID),
                       FOREIGN KEY (BRANCH_ID)   REFERENCES BRANCH(BRANCH_ID)
                     );
CREATE TABLE TRANSACTIONS (
                           TXN_ID           BIGINT AUTO_INCREMENT PRIMARY KEY,
						   ACCOUNT_ID       INT NOT NULL,
                           TXN_TYPE         ENUM('DEPOSIT','WITHDRAWAL','TRANSFER_IN','TRANSFER_OUT','EMI','LOAN_DISBURSAL') NOT NULL,
                           AMOUNT           DECIMAL(15,2) NOT NULL CHECK (AMOUNT > 0),
                           BALANCE_AFTER    DECIMAL(15,2) NOT NULL,
                           TXN_TIME         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
						   REMARKS          VARCHAR(200),
                           FOREIGN KEY (ACCOUNT_ID) REFERENCES ACCOUNT(ACCOUNT_ID)
                          );
CREATE TABLE LOAN_TYPE (
                       LOAN_TYPE_ID        INT AUTO_INCREMENT PRIMARY KEY,
                       TYPE_NAME           VARCHAR(40) NOT NULL UNIQUE,
                       INTEREST_RATE       DECIMAL(5,2) NOT NULL,
                       MAX_TENURE_MONTHS   INT NOT NULL
                       );
CREATE TABLE LOAN (
                    LOAN_ID          INT AUTO_INCREMENT PRIMARY KEY,
                    CUSTOMER_ID      INT NOT NULL,
                    ACCOUNT_ID       INT NOT NULL,
                    LOAN_TYPE_ID     INT NOT NULL,
                    PRINCIPAL        DECIMAL(15,2) NOT NULL CHECK (PRINCIPAL > 0),
                    INTEREST_RATE    DECIMAL(5,2) NOT NULL,
                    TENURE_MONTHS    INT NOT NULL CHECK (TENURE_MONTHS > 0),
                    EMI_AMOUNT       DECIMAL(15,2),
                    STATUS           ENUM('APPLIED','APPROVED','REJECTED','ACTIVE','CLOSED') DEFAULT 'APPLIED',
                    APPLIED_ON       DATE NOT NULL DEFAULT (CURRENT_DATE),
                    APPROVED_ON      DATE,
                    FOREIGN KEY (CUSTOMER_ID)  REFERENCES CUSTOMER(CUSTOMER_ID),
                    FOREIGN KEY (ACCOUNT_ID)   REFERENCES ACCOUNT(ACCOUNT_ID),
				    FOREIGN KEY (LOAN_TYPE_ID) REFERENCES LOAN_TYPE(LOAN_TYPE_ID)
                     );
CREATE TABLE LOAN_PAYMENT (
                           PAYMENT_ID    INT AUTO_INCREMENT PRIMARY KEY,
                           LOAN_ID       INT NOT NULL,
                           DUE_DATE      DATE NOT NULL,
                           PAID_DATE     DATE,
                           AMOUNT        DECIMAL(15,2) NOT NULL,
						   STATUS        ENUM('DUE','PAID','OVERDUE') DEFAULT 'DUE',
                           FOREIGN KEY (LOAN_ID) REFERENCES LOAN(LOAN_ID)
                           );

                   
                   

