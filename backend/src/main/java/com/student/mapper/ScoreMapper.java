package com.student.mapper;

import com.student.entity.Score;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 成绩数据访问接口
 */
public interface ScoreMapper {

    /**
     * 分页查询成绩列表
     */
    List<Score> findList(@Param("keyword") String keyword,
                         @Param("studentId") String studentId,
                         @Param("courseId") String courseId,
                         @Param("offset") int offset,
                         @Param("limit") int limit);

    /**
     * 查询总数
     */
    long count(@Param("keyword") String keyword,
               @Param("studentId") String studentId,
               @Param("courseId") String courseId);

    /**
     * 根据ID查询
     */
    Score findById(@Param("id") Long id);

    /**
     * 新增成绩
     */
    int insert(Score score);

    /**
     * 更新成绩
     */
    int update(Score score);

    /**
     * 删除成绩
     */
    int deleteById(@Param("id") Long id);

    /**
     * 检查成绩是否已存在
     */
    Score findByStudentCourse(@Param("studentId") String studentId,
                              @Param("courseId") String courseId,
                              @Param("semester") String semester);
}
