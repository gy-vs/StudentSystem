package com.student.service.impl;

import com.student.entity.Score;
import com.student.mapper.ScoreMapper;
import com.student.service.ScoreService;
import com.student.util.PageResult;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 成绩服务实现类
 */
@Service
public class ScoreServiceImpl implements ScoreService {

    private static final Logger logger = LoggerFactory.getLogger(ScoreServiceImpl.class);

    @Autowired
    private ScoreMapper scoreMapper;

    @Override
    public PageResult<Score> findPage(String keyword, String studentId, String courseId, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Score> list = scoreMapper.findList(keyword, studentId, courseId, offset, pageSize);
        long total = scoreMapper.count(keyword, studentId, courseId);
        return new PageResult<>(list, total, pageNum, pageSize);
    }

    @Override
    public Score findById(Long id) {
        return scoreMapper.findById(id);
    }

    @Override
    @Transactional
    public boolean save(Score score) {
        Score existing = scoreMapper.findByStudentCourse(
                score.getStudentId(), score.getCourseId(), score.getSemester());
        if (existing != null) {
            logger.warn("该学期成绩记录已存在: 学生={}, 课程={}, 学期={}",
                    score.getStudentId(), score.getCourseId(), score.getSemester());
            return false;
        }
        int rows = scoreMapper.insert(score);
        logger.info("新增成绩: 学生={}, 课程={}", score.getStudentId(), score.getCourseId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean update(Score score) {
        int rows = scoreMapper.update(score);
        logger.info("更新成绩: id={}", score.getId());
        return rows > 0;
    }

    @Override
    @Transactional
    public boolean delete(Long id) {
        int rows = scoreMapper.deleteById(id);
        logger.info("删除成绩: id={}", id);
        return rows > 0;
    }
}
