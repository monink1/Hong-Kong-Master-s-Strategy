USE `mysql-life`;  
CREATE TABLE `user` (
  `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID（自增主键）',
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名（唯一，非空）',
  `password` VARCHAR(64) NOT NULL COMMENT '密码（SHA256加密后存储，非空）'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户账号表';

CREATE TABLE `things` (
  `Rank` INT PRIMARY KEY COMMENT '序号（主键，对应100things中的编号）',
  `Things-Ch` TEXT NOT NULL COMMENT '中文事项内容（非空）',
  `Things-En` TEXT NOT NULL COMMENT '英文事项内容（非空）'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='待办事项表（包含100件事的中英文描述）';

CREATE TABLE `apps` (
  `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '应用ID（自增主键）',
  `Type` VARCHAR(100) NOT NULL COMMENT '应用类型（非空，用于筛选）',
  `App_name` VARCHAR(200) NOT NULL COMMENT '应用名称（非空）',
  `App_use` TEXT COMMENT '应用用途说明',
  `Related_app` VARCHAR(200) COMMENT '相关应用'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='应用信息表';

CREATE TABLE IF NOT EXISTS game_sales (
    `Rank` INT PRIMARY KEY,  -- 数据集 Rank 唯一无重复，直接设为主键
    `Name` VARCHAR(255) NOT NULL,  -- 游戏名称（部分名称较长，用255足够）
    `Platform` VARCHAR(50),  -- 平台（如 Wii、PS3）
    `Year` YEAR NULL,  -- 发行年份（数据集中部分为空，设为允许NULL）
    `Genre` VARCHAR(50),  -- 游戏类型（如 Sports、Action）
    `Publisher` VARCHAR(100),  -- 发行商（如 Nintendo、Activision）
    `NA_Sales` FLOAT,  -- 北美销售额
    `EU_Sales` FLOAT,  -- 欧洲销售额
    `JP_Sales` FLOAT,  -- 日本销售额
    `Other_Sales` FLOAT,  -- 其他地区销售额
    `Global_Sales` FLOAT  -- 全球销售额
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;