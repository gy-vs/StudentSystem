package com.student.controller;

import com.student.entity.Course;
import com.student.service.CourseService;
import com.student.util.PageResult;
import com.student.util.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 课程管理控制器
 */
@RestController
@RequestMapping("/api/course")
public class CourseController {

    private static final Logger logger = LoggerFactory.getLogger(CourseController.class);

    @Autowired
    private CourseService courseService;

    /**
     * 分页查询课程列表
     */
    @GetMapping("/list")
    public Result<PageResult<Course>> list(
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "1") int pageNum,
            @RequestParam(defaultValue = "10") int pageSize) {
        try {
            PageResult<Course> page = courseService.findPage(keyword, pageNum, pageSize);
            return Result.success(page);
        } catch (Exception e) {
            logger.error("查询课程列表失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 查询所有课程
     */
    @GetMapping("/all")
    public Result<List<Course>> all() {
        try {
            List<Course> list = courseService.findAll();
            return Result.success(list);
        } catch (Exception e) {
            logger.error("查询所有课程失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 根据课程编号查询
     */
    @GetMapping("/{courseId}")
    public Result<Course> get(@PathVariable String courseId) {
        try {
            Course course = courseService.findById(courseId);
            if (course != null) {
                return Result.success(course);
            } else {
                return Result.error("课程不存在");
            }
        } catch (Exception e) {
            logger.error("查询课程失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 新增课程
     */
    @PostMapping
    public Result<Void> add(@RequestBody Course course) {
        try {
            if (course.getCourseId() == null || course.getCourseId().isEmpty()) {
                return Result.error("课程编号不能为空");
            }
            if (course.getCourseName() == null || course.getCourseName().isEmpty()) {
                return Result.error("课程名称不能为空");
            }
            boolean success = courseService.save(course);
            if (success) {
                return Result.success();
            } else {
                return Result.error("课程编号已存在");
            }
        } catch (Exception e) {
            logger.error("新增课程失败", e);
            return Result.error("新增失败");
        }
    }

    /**
     * 更新课程
     */
    @PutMapping
    public Result<Void> update(@RequestBody Course course) {
        try {
            if (course.getCourseId() == null || course.getCourseId().isEmpty()) {
                return Result.error("课程编号不能为空");
            }
            boolean success = courseService.update(course);
            if (success) {
                return Result.success();
            } else {
                return Result.error("更新失败");
            }
        } catch (Exception e) {
            logger.error("更新课程失败", e);
            return Result.error("更新失败");
        }
    }

    /**
     * 删除课程
     */
    @DeleteMapping("/{courseId}")
    public Result<Void> delete(@PathVariable String courseId) {
        try {
            boolean success = courseService.delete(courseId);
            if (success) {
                return Result.success();
            } else {
                return Result.error("删除失败");
            }
        } catch (Exception e) {
            logger.error("删除课程失败", e);
            return Result.error("删除失败，可能存在关联成绩");
        }
    }
}
