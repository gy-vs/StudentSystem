package com.student.service;

import com.student.entity.Score;
import com.student.util.PageResult;

/**
 * 成绩服务接口
 */
public interface ScoreService {

    /**
     * 分页查询成绩
     */
    PageResult<Score> findPage(String keyword, String studentId, String courseId, int pageNum, int pageSize);

    /**
     * 根据ID查询
     */
    Score findById(Long id);

    /**
     * 新增成绩
     */
    boolean save(Score score);

    /**
     * 更新成绩
     */
    boolean update(Score score);

    /**
     * 删除成绩
     */
    boolean delete(Long id);
}
