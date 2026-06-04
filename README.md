RewardHub Database Setup

1 – Pull MySQL 8 Image
docker pull mysql:8.0

2 – Run MySQL Container
docker run -d
  --name rewardhub-mysql
  -e MYSQL\_ROOT\_PASSWORD=root123
  -e MYSQL\_DATABASE=rewardhub
  -p 3306:3306
  mysql:8.0

3 – Verify Running Container
docker ps

4 – Connect to MySQL
docker exec -it rewardhub-mysql mysql -u root -p root123

SHOW DATABASES;
USE rewardhub;
SHOW TABLES;

Expected Tables:
* users
* transactions
* redemptions
