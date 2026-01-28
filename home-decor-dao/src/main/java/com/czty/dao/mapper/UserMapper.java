package com.czty.dao.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.czty.dao.entity.User;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户Mapper
 *
 * @author 常州泰宇
 */
@Mapper
public interface UserMapper extends BaseMapper<User> {
}
