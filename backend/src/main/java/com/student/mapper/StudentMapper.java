package com.student.mapper;

import com.student.entity.Student;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 学生数据访问接口
 */
public interface StudentMapper {

    /**
     * 分页查询学生列表
     */
    List<Student> findList(@Param("keyword") String keyword,
                           @Param("offset") int offset,
                           @Param("limit") int limit);

    /**
     * 查询总数
     */
    long count(@Param("keyword") String keyword);

    /**
     * 根据学号查询
     */
    Student findById(@Param("studentId") String studentId);

    /**
     * 新增学生
     */
    int insert(Student student);

    /**
     * 更新学生
     */
    int update(Student student);

    /**
     * 删除学生
     */
    int deleteById(@Param("studentId") String studentId);

    /**
     * 查询所有学生（用于下拉选择）
     */
    List<Student> findAll();
}
