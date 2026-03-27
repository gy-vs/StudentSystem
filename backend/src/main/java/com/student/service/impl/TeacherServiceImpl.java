package com.student.service.impl;

import com.student.entity.Teacher;
import com.student.mapper.TeacherMapper;
import com.student.service.TeacherService;
import com.student.util.PageResult;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 教师服务实现类
 */
@Service
public class TeacherServiceImpl implements TeacherService {

    private static final Logger logger = LoggerFactory.getLogger(TeacherServiceImpl.class);

    @Autowired
    private TeacherMapper teacherMapper;

    @Override
    public PageResult<Teacher> findPage(String keyword, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Teacher> list = teacherMapper.findList(keyword, offset, pageSize);
        long total = teacherMapper.count(keyword);
        return new PageResult<>(list, total, pageNum, pageSize);
    }

    @Override
    public Teacher findById(String teacherId) {
        return teacherMapper.findById(teacherId);
    }

    @Override
    @Transactional
    public boolean save(Teacher teacher) {
        if (teacherMapper.findById(teacher.getTeacherId()) != null) {
            logger.warn("工号已存在: {}", teacher.getTeacherId());
            return false;
        }
        int rows = teacherMapper.insert(teacher);
        logger.info("新增教师: {}", teacher.getTeacherId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean update(Teacher teacher) {
        int rows = teacherMapper.update(teacher);
        logger.info("更新教师: {}", teacher.getTeacherId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean delete(String teacherId) {
        int rows = teacherMapper.deleteById(teacherId);
        logger.info("删除教师: {}", teacherId);
        return rows > 0;
    }

    @Override
    public List<Teacher> findAll() {
        return teacherMapper.findAll();
    }
}
