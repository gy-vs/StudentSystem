package com.student.service;

import com.student.entity.Student;
import com.student.util.PageResult;

import java.util.List;

/**
 * 学生服务接口
 */
public interface StudentService {

    /**
     * 分页查询学生
     */
    PageResult<Student> findPage(String keyword, int pageNum, int pageSize);

    /**
     * 根据学号查询
     */
    Student findById(String studentId);

    /**
     * 新增学生
     */
    boolean save(Student student);

    /**
     * 更新学生
     */
    boolean update(Student student);

    /**
     * 删除学生
     */
    boolean delete(String studentId);

    /**
     * 查询所有学生
     */
    List<Student> findAll();
}
