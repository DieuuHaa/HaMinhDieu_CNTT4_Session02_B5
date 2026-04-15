-- 1.liệt kê ...
	-- số dư âm: ng dùng thực hiện thanh toán món hàng đắt hơn số sư tk của mình
    -- giao dịch: lịch sử giao dịch không gắn với vì thanh toán nào 
    -- trùng lặp ví thanh táon: 1 ng dùng cố tình tạo nhiều tài khoản để đuọcw nhận khuyến mãi
-- 2.
create table users(
	userID int primary key,
	userName varchar(50) not null
);
create table wallets(
    walletID int primary key,
    userID int not null,
    constraint userwallet unique (userID),
    balance decimal(15, 2) not null default 0 check (balance >= 0),
    foreign key (userID) references users(userID)
);
create table transactions (
    transactionID int primary key,
    walletID int not null,
    transactiontype varchar(20) not null,
    amount decimal(15, 2) not null check (amount > 0),
    createdat datetime default current_timestamp,
    status varchar(20) not null default 'đang xử lí',
    foreign key (walletID) references wallets(walletID)
);
