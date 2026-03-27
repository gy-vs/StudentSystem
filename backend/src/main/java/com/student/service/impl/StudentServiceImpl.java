package com.student.service.impl;

import com.student.entity.Student;
import com.student.mapper.StudentMapper;
import com.student.service.StudentService;
import com.student.util.PageResult;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 学生服务实现类
 */
@Service
public class StudentServiceImpl implements StudentService {

    private static final Logger logger = LoggerFactory.getLogger(StudentServiceImpl.class);

    @Autowired
    private StudentMapper studentMapper;

    @Override
    public PageResult<Student> findPage(String keyword, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Student> list = studentMapper.findList(keyword, offset, pageSize);
        long total = studentMapper.count(keyword);
        return new PageResult<>(list, total, pageNum, pageSize);
    }

    @Override
    public Student findById(String studentId) {
        return studentMapper.findById(studentId);
    }

    @Override
    @Transactional
    public boolean save(Student student) {
        if (studentMapper.findById(student.getStudentId()) != null) {
            logger.warn("学号已存在: {}", student.getStudentId());
            return false;
        }
        int rows = studentMapper.insert(student);
        logger.info("新增学生: {}", student.getStudentId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean update(Student student) {
        int rows = studentMapper.update(student);
        logger.info("更新学生: {}", student.getStudentId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean delete(String studentId) {
        int rows = studentMapper.deleteById(studentId);
        logger.info("删除学生: {}", studentId);
        return rows > 0;
    }

    @Override
    public List<Student> findAll() {
        return studentMapper.findAll();
    }
}
