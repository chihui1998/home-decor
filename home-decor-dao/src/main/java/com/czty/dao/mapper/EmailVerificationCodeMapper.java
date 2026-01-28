package com.czty.dao.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.czty.dao.entity.EmailVerificationCode;
import org.apache.ibatis.annotations.Mapper;

/**
 * 邮箱验证码Mapper
 *
 * @author 常州泰宇
 */
@Mapper
public interface EmailVerificationCodeMapper extends BaseMapper<EmailVerificationCode> {
}
