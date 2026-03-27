package com.student.controller;

import com.student.entity.Score;
import com.student.service.ScoreService;
import com.student.util.PageResult;
import com.student.util.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 成绩管理控制器
 */
@RestController
@RequestMapping("/api/score")
public class ScoreController {

    private static final Logger logger = LoggerFactory.getLogger(ScoreController.class);

    @Autowired
    private ScoreService scoreService;

    /**
     * 分页查询成绩列表
     */
    @GetMapping("/list")
    public Result<PageResult<Score>> list(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String studentId,
            @RequestParam(required = false) String courseId,
            @RequestParam(defaultValue = "1") int pageNum,
            @RequestParam(defaultValue = "10") int pageSize) {
        try {
            PageResult<Score> page = scoreService.findPage(keyword, courseId, studentId, pageNum, pageSize);
            return Result.success(page);
        } catch (Exception e) {
            logger.error("查询成绩列表失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 根据ID查询
     */
    @GetMapping("/{id}")
    public Result<Score> get(@PathVariable Long id) {
        try {
            Score score = scoreService.findById(id);
            if (score != null) {
                return Result.success(score);
            } else {
                return Result.error("成绩记录不存在");
            }
        } catch (Exception e) {
            logger.error("查询成绩失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 新增成绩
     */
    @PostMapping
    public Result<Void> add(@RequestBody Score score) {
        try {
            if (score.getStudentId() == null || score.getStudentId().isEmpty()) {
                return Result.error("学生不能为空");
            }
            if (score.getCourseId() == null || score.getCourseId().isEmpty()) {
                return Result.error("课程不能为空");
            }
            if (score.getScore() == null) {
                return Result.error("成绩不能为空");
            }
            if (score.getSemester() == null || score.getSemester().isEmpty()) {
                return Result.error("学期不能为空");
            }
            boolean success = scoreService.save(score);
            if (success) {
                return Result.success();
            } else {
                return Result.error("该学期成绩记录已存在");
            }
        } catch (Exception e) {
            logger.error("新增成绩失败", e);
            return Result.error("新增失败");
        }
    }

    /**
     * 更新成绩
     */
    @PutMapping
    public Result<Void> update(@RequestBody Score score) {
        try {
            if (score.getId() == null) {
                return Result.error("记录ID不能为空");
            }
            boolean success = scoreService.update(score);
            if (success) {
                return Result.success();
            } else {
                return Result.error("更新失败");
            }
        } catch (Exception e) {
            logger.error("更新成绩失败", e);
            return Result.error("更新失败");
        }
    }

    /**
     * 删除成绩
     */
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        try {
            boolean success = scoreService.delete(id);
            if (success) {
                return Result.success();
            } else {
                return Result.error("删除失败");
            }
        } catch (Exception e) {
            logger.error("删除成绩失败", e);
            return Result.error("删除失败");
        }
    }
}
