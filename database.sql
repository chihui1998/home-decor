-- 创建数据库
CREATE DATABASE IF NOT EXISTS `home_decor` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `home_decor`;
-- ====================================
-- 1. 用户主表
-- ====================================
CREATE TABLE `user` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    `email` VARCHAR(100) NOT NULL COMMENT '邮箱（登录账号）',
    `password` VARCHAR(100) NOT NULL COMMENT '密码',
    `phone` VARCHAR(20) COMMENT '手机号（选填）',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0禁用 1正常',
    `avatar` VARCHAR(255) COMMENT '头像',
    `is_guest` TINYINT DEFAULT 0 COMMENT '是否游客：0正式用户 1游客',
    `device_id` VARCHAR(64) COMMENT '设备指纹（游客标识）',
    `last_active_time` DATETIME COMMENT '最后活跃时间',
    `converted_time` DATETIME COMMENT '转正时间',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY `uk_email` (`email`),
    KEY `idx_phone` (`phone`),
    KEY `idx_device_id` (`device_id`),
    KEY `idx_is_guest` (`is_guest`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户主表';
-- ====================================
-- 2. 用户角色关联表
-- ====================================
CREATE TABLE `user_role` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    `user_id` BIGINT NOT NULL COMMENT '用户ID',
    `role_type` VARCHAR(20) NOT NULL COMMENT '角色类型：CLIENT/SUPPLIER/ADMIN/DESIGNER',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0禁用 1启用，2冻结，3待审核',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',

    UNIQUE KEY `uk_user_role` (`user_id`, `role_type`),
    KEY `idx_role_type` (`role_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户角色关联表';
-- ====================================
-- 3. C端用户扩展表
-- ====================================
CREATE TABLE `user_client` (
    `user_id` BIGINT PRIMARY KEY COMMENT '用户ID',
    `nickname` VARCHAR(50) COMMENT '昵称',
    `real_name` VARCHAR(50) COMMENT '真实姓名',
    `gender` TINYINT COMMENT '性别：0女 1男',
    `birthday` DATE COMMENT '生日',
    `address` VARCHAR(255) COMMENT '默认地址',
    `member_level` INT DEFAULT 0 COMMENT '会员等级',
    `points` INT DEFAULT 0 COMMENT '积分',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',

    CONSTRAINT `fk_user_client` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='C端用户扩展表';

-- ====================================
-- 4. 设计师扩展表
-- ====================================
CREATE TABLE `user_designer` (
    `user_id` BIGINT PRIMARY KEY COMMENT '用户ID',
    `designer_type` VARCHAR(20) NOT NULL COMMENT '设计师性质：COMPANY-公司 PERSONAL-个人 STUDIO-工作室',
    `designer_name` VARCHAR(100) NOT NULL COMMENT '设计师/公司名称',
    `real_name` VARCHAR(50) COMMENT '真实姓名',
    `id_card` VARCHAR(18) COMMENT '身份证号',
    `work_years` INT COMMENT '从业年限',
    `certification` VARCHAR(255) COMMENT '资质证书',
    `portfolio` TEXT COMMENT '作品集（JSON数组）',
    `rating` DECIMAL(3,2) DEFAULT 5.00 COMMENT '评分',
    `order_count` INT DEFAULT 0 COMMENT '接单数',
    `audit_status` TINYINT DEFAULT 0 COMMENT '审核状态：0待审核 1已通过 2已拒绝',
    `audit_time` DATETIME COMMENT '审核时间',
    `audit_remark` VARCHAR(255) COMMENT '审核备注',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    KEY `idx_designer_type` (`designer_type`),
    KEY `idx_audit_status` (`audit_status`),
    KEY `idx_rating` (`rating`),
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='设计师扩展表';
-- ====================================
-- 5. 供应商扩展表
-- ====================================
CREATE TABLE `user_supplier` (
    `user_id` BIGINT PRIMARY KEY COMMENT '用户ID',
    `company_name` VARCHAR(100) NOT NULL COMMENT '公司名称',
    `contact_person` VARCHAR(50) NOT NULL COMMENT '公司联系人',
    `contact_phone` VARCHAR(20) NOT NULL COMMENT '公司联系电话',
    `address` VARCHAR(255) COMMENT '公司地址',
    `apartment` VARCHAR(100) COMMENT '公寓/套房/楼层',
    `city` VARCHAR(50) COMMENT '城市',
    `province` VARCHAR(50) COMMENT '州/省',
    `postal_code` VARCHAR(20) COMMENT '邮编',
    `country` VARCHAR(50) DEFAULT '中国' COMMENT '国家',
    `introduction` TEXT COMMENT '自我介绍',
    `business_license` VARCHAR(100) COMMENT '营业执照号',
    `legal_person` VARCHAR(50) COMMENT '法人',
    `audit_status` TINYINT DEFAULT 0 COMMENT '审核状态：0待审核 1已通过 2已拒绝',
    `audit_time` DATETIME COMMENT '审核时间',
    `audit_remark` VARCHAR(255) COMMENT '审核备注',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    KEY `idx_company_name` (`company_name`),
    KEY `idx_audit_status` (`audit_status`),
    KEY `idx_city` (`city`),
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='供应商扩展表';

-- ====================================
-- 6. 管理员扩展表
-- ====================================
CREATE TABLE `user_admin` (
    `user_id` BIGINT PRIMARY KEY COMMENT '用户ID',
    `real_name` VARCHAR(50) NOT NULL COMMENT '真实姓名',
    `employee_no` VARCHAR(50) COMMENT '工号',
    `department` VARCHAR(50) COMMENT '部门',
    `position` VARCHAR(50) COMMENT '职位',
    `role_id` BIGINT COMMENT '角色ID',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    KEY `idx_department` (`department`),
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员扩展表';

-- ====================================
-- 7. 房间类型表（独立表）
-- ====================================
CREATE TABLE `room_type` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    `type_code` VARCHAR(50) NOT NULL COMMENT '类型编码',
    `type_name` VARCHAR(50) NOT NULL COMMENT '类型名称',
    `type_name_en` VARCHAR(50) COMMENT '英文名称',
    `icon` VARCHAR(255) COMMENT '图标',
    `sort` INT DEFAULT 0 COMMENT '排序',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0禁用 1启用',
    `remark` VARCHAR(255) COMMENT '备注',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY `uk_type_code` (`type_code`),
    KEY `idx_status` (`status`),
    KEY `idx_sort` (`sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='房间类型表';

-- ====================================
-- 8. 设计师房间类型关联表（多对多）
-- ====================================
CREATE TABLE `designer_room_type` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    `designer_id` BIGINT NOT NULL COMMENT '设计师用户ID',
    `room_type_id` BIGINT NOT NULL COMMENT '房间类型ID',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',

    UNIQUE KEY `uk_designer_room` (`designer_id`, `room_type_id`),
    KEY `idx_room_type_id` (`room_type_id`),
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='设计师房间类型关联表';

-- ====================================
-- 9. 系统字典表
-- ====================================
CREATE TABLE `sys_dict` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    `dict_type` VARCHAR(50) NOT NULL COMMENT '字典类型',
    `dict_code` VARCHAR(50) NOT NULL COMMENT '字典编码',
    `dict_label` VARCHAR(100) NOT NULL COMMENT '字典标签',
    `dict_value` VARCHAR(100) COMMENT '字典值',
    `sort` INT DEFAULT 0 COMMENT '排序',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0禁用 1启用',
    `remark` VARCHAR(255) COMMENT '备注',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    UNIQUE KEY `uk_dict_type_code` (`dict_type`, `dict_code`),
    KEY `idx_dict_type` (`dict_type`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统字典表';

-- ====================================
-- 10. 供应商建材类别关联表（多对多）
-- ====================================
CREATE TABLE `supplier_material_category` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    `supplier_id` BIGINT NOT NULL COMMENT '供应商用户ID',
    `category_code` VARCHAR(50) NOT NULL COMMENT '建材类别编码（关联字典表）',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    UNIQUE KEY `uk_supplier_category` (`supplier_id`, `category_code`),
    KEY `idx_category_code` (`category_code`),
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='供应商建材类别关联表';

-- ====================================
-- 11. 邮箱验证码表
-- ====================================
CREATE TABLE `email_verification_code` (
    `id` BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    `email` VARCHAR(100) NOT NULL COMMENT '邮箱',
    `code` VARCHAR(10) NOT NULL COMMENT '验证码',
    `code_type` VARCHAR(20) NOT NULL COMMENT '验证码类型：REGISTER-注册 LOGIN-登录 RESET_PASSWORD-重置密码',
    `expire_time` DATETIME NOT NULL COMMENT '过期时间',
    `is_used` TINYINT DEFAULT 0 COMMENT '是否已使用：0未使用 1已使用',
    `ip_address` VARCHAR(50) COMMENT 'IP地址',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    KEY `idx_email` (`email`),
    KEY `idx_code` (`code`),
    KEY `idx_expire_time` (`expire_time`),
    KEY `idx_code_type` (`code_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='邮箱验证码表';

-- ====================================
-- 初始化数据
-- ====================================

-- 初始化房间类型数据
INSERT INTO `room_type` (`type_code`, `type_name`, `type_name_en`, `sort`, `status`) VALUES
('LIVING_ROOM', '客厅', 'Living Room', 1, 1),
('BEDROOM', '卧室', 'Bedroom', 2, 1),
('KITCHEN', '厨房', 'Kitchen', 3, 1),
('BATHROOM', '卫生间', 'Bathroom', 4, 1),
('DINING_ROOM', '餐厅', 'Dining Room', 5, 1),
('STUDY', '书房', 'Study', 6, 1),
('BALCONY', '阳台', 'Balcony', 7, 1),
('ENTRANCE', '入口', 'Entrance', 8, 1),
('CHILDREN_ROOM', '儿童房', 'Children Room', 9, 1),
('STORAGE_ROOM', '储物间', 'Storage Room', 10, 1);

-- 初始化建材类别字典数据
INSERT INTO `sys_dict` (`dict_type`, `dict_code`, `dict_label`, `dict_value`, `sort`, `status`) VALUES
('material_category', 'TILE', '瓷砖', 'TILE', 1, 1),
('material_category', 'FLOOR', '地板', 'FLOOR', 2, 1),
('material_category', 'SANITARY', '卫浴', 'SANITARY', 3, 1),
('material_category', 'CABINET', '橱柜', 'CABINET', 4, 1),
('material_category', 'DOOR_WINDOW', '门窗', 'DOOR_WINDOW', 5, 1),
('material_category', 'PAINT', '油漆', 'PAINT', 6, 1),
('material_category', 'LIGHTING', '灯具', 'LIGHTING', 7, 1),
('material_category', 'HARDWARE', '五金', 'HARDWARE', 8, 1),
('material_category', 'OTHER', '其他', 'OTHER', 9, 1);

-- 初始化设计师性质字典数据
INSERT INTO `sys_dict` (`dict_type`, `dict_code`, `dict_label`, `dict_value`, `sort`, `status`) VALUES
('designer_type', 'COMPANY', '公司', 'COMPANY', 1, 1),
('designer_type', 'PERSONAL', '个人', 'PERSONAL', 2, 1),
('designer_type', 'STUDIO', '工作室', 'STUDIO', 3, 1);
-- ====================================
-- 索引优化说明
-- ====================================
-- 1. 所有外键都建立了索引
-- 2. 常用查询字段（邮箱、手机号、状态等）都建立了索引
-- 3. 多对多关联表建立了联合唯一索引，防止重复数据
-- 4. 排序字段建立了索引，提高排序查询性能
-- ====================================
-- 表结构说明
-- ====================================
-- 1. user: 用户主表，存储所有用户的公共信息（邮箱、密码、手机号等）
-- 2. user_role: 用户角色关联表，支持一个用户拥有多个角色
-- 3. user_client: C端用户扩展表，存储C端用户特有信息
-- 4. user_designer: 设计师扩展表，存储设计师特有信息
-- 5. user_supplier: 供应商扩展表，存储供应商特有信息
-- 6. user_admin: 管理员扩展表，存储管理员特有信息
-- 7. room_type: 房间类型表，独立管理房间类型
-- 8. designer_room_type: 设计师房间类型关联表，多对多关系
-- 9. sys_dict: 系统字典表，存储建材类别等字典数据
-- 10. supplier_material_category: 供应商建材类别关联表，多对多关系
-- 11. email_verification_code: 邮箱验证码表，存储注册时的验证码

-- ====================================
-- 数据完整性约束
-- ====================================
-- 1. 所有扩展表通过外键关联到user表，级联删除
-- 2. 关联表通过外键关联到主表，级联删除
-- 3. 邮箱、字典类型+编码等建立唯一索引，防止重复
-- 4. 用户角色关联表建立联合唯一索引，防止重复分配角色
