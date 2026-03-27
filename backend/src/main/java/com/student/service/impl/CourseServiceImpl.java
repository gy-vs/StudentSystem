package com.student.service.impl;

import com.student.entity.Course;
import com.student.mapper.CourseMapper;
import com.student.service.CourseService;
import com.student.util.PageResult;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 课程服务实现类
 */
@Service
public class CourseServiceImpl implements CourseService {

    private static final Logger logger = LoggerFactory.getLogger(CourseServiceImpl.class);

    @Autowired
    private CourseMapper courseMapper;

    @Override
    public PageResult<Course> findPage(String keyword, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Course> list = courseMapper.findList(keyword, offset, pageSize);
        long total = courseMapper.count(keyword);
        return new PageResult<>(list, total, pageNum, pageSize);
    }

    @Override
    public Course findById(String courseId) {
        return courseMapper.findById(courseId);
    }

    @Override
    @Transactional
    public boolean save(Course course) {
        if (courseMapper.findById(course.getCourseId()) != null) {
            logger.warn("课程编号已存在: {}", course.getCourseId());
            return false;
        }
        int rows = courseMapper.insert(course);
        logger.info("新增课程: {}", course.getCourseId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean update(Course course) {
        int rows = courseMapper.update(course);
        logger.info("更新课程: {}", course.getCourseId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean delete(String courseId) {
        int rows = courseMapper.deleteById(courseId);
        logger.info("删除课程: {}", courseId);
        return rows > 0;
    }

    @Override
    public List<Course> findAll() {
        return courseMapper.findAll();
    }
}
