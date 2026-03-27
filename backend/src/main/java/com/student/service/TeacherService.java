package com.student.service;

import com.student.entity.Teacher;
import com.student.util.PageResult;

import java.util.List;

/**
 * 教师服务接口
 */
public interface TeacherService {

    /**
     * 分页查询教师
     */
    PageResult<Teacher> findPage(String keyword, int pageNum, int pageSize);

    /**
     * 根据工号查询
     */
    Teacher findById(String teacherId);

    /**
     * 新增教师
     */
    boolean save(Teacher teacher);

    /**
     * 更新教师
     */
    boolean update(Teacher teacher);

    /**
     * 删除教师
     */
    boolean delete(String teacherId);

    /**
     * 查询所有教师
     */
    List<Teacher> findAll();
}
