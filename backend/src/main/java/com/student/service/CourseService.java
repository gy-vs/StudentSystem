package com.student.service;

import com.student.entity.Course;
import com.student.util.PageResult;

import java.util.List;

/**
 * 课程服务接口
 */
public interface CourseService {

    /**
     * 分页查询课程
     */
    PageResult<Course> findPage(String keyword, int pageNum, int pageSize);

    /**
     * 根据课程编号查询
     */
    Course findById(String courseId);

    /**
     * 新增课程
     */
    boolean save(Course course);

    /**
     * 更新课程
     */
    boolean update(Course course);

    /**
     * 删除课程
     */
    boolean delete(String courseId);

    /**
     * 查询所有课程
     */
    List<Course> findAll();
}
