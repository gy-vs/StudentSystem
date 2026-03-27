package com.student.mapper;

import com.student.entity.Course;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 课程数据访问接口
 */
public interface CourseMapper {

    /**
     * 分页查询课程列表
     */
    List<Course> findList(@Param("keyword") String keyword,
                          @Param("offset") int offset,
                          @Param("limit") int limit);

    /**
     * 查询总数
     */
    long count(@Param("keyword") String keyword);

    /**
     * 根据课程编号查询
     */
    Course findById(@Param("courseId") String courseId);

    /**
     * 新增课程
     */
    int insert(Course course);

    /**
     * 更新课程
     */
    int update(Course course);

    /**
     * 删除课程
     */
    int deleteById(@Param("courseId") String courseId);

    /**
     * 查询所有课程（用于下拉选择）
     */
    List<Course> findAll();
}
