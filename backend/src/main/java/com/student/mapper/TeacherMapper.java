package com.student.mapper;

import com.student.entity.Teacher;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 教师数据访问接口
 */
public interface TeacherMapper {

    /**
     * 分页查询教师列表
     */
    List<Teacher> findList(@Param("keyword") String keyword,
                           @Param("offset") int offset,
                           @Param("limit") int limit);

    /**
     * 查询总数
     */
    long count(@Param("keyword") String keyword);

    /**
     * 根据工号查询
     */
    Teacher findById(@Param("teacherId") String teacherId);

    /**
     * 新增教师
     */
    int insert(Teacher teacher);

    /**
     * 更新教师
     */
    int update(Teacher teacher);

    /**
     * 删除教师
     */
    int deleteById(@Param("teacherId") String teacherId);

    /**
     * 查询所有教师（用于下拉选择）
     */
    List<Teacher> findAll();
}
