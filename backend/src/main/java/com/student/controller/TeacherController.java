package com.student.controller;

import com.student.entity.Teacher;
import com.student.service.TeacherService;
import com.student.util.PageResult;
import com.student.util.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 教师管理控制器
 */
@RestController
@RequestMapping("/api/teacher")
public class TeacherController {

    private static final Logger logger = LoggerFactory.getLogger(TeacherController.class);

    @Autowired
    private TeacherService teacherService;

    /**
     * 分页查询教师列表
     */
    @GetMapping("/list")
    public Result<PageResult<Teacher>> list(
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "1") int pageNum,
            @RequestParam(defaultValue = "10") int pageSize) {
        try {
            PageResult<Teacher> page = teacherService.findPage(keyword, pageNum, pageSize);
            return Result.success(page);
        } catch (Exception e) {
            logger.error("查询教师列表失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 查询所有教师
     */
    @GetMapping("/all")
    public Result<List<Teacher>> all() {
        try {
            List<Teacher> list = teacherService.findAll();
            return Result.success(list);
        } catch (Exception e) {
            logger.error("查询所有教师失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 根据工号查询
     */
    @GetMapping("/{teacherId}")
    public Result<Teacher> get(@PathVariable String teacherId) {
        try {
            Teacher teacher = teacherService.findById(teacherId);
            if (teacher != null) {
                return Result.success(teacher);
            } else {
                return Result.error("教师不存在");
            }
        } catch (Exception e) {
            logger.error("查询教师失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 新增教师
     */
    @PostMapping
    public Result<Void> add(@RequestBody Teacher teacher) {
        try {
            if (teacher.getTeacherId() == null || teacher.getTeacherId().isEmpty()) {
                return Result.error("工号不能为空");
            }
            if (teacher.getName() == null || teacher.getName().isEmpty()) {
                return Result.error("姓名不能为空");
            }
            boolean success = teacherService.save(teacher);
            if (success) {
                return Result.success();
            } else {
                return Result.error("工号已存在");
            }
        } catch (Exception e) {
            logger.error("新增教师失败", e);
            return Result.error("新增失败");
        }
    }

    /**
     * 更新教师
     */
    @PutMapping
    public Result<Void> update(@RequestBody Teacher teacher) {
        try {
            if (teacher.getTeacherId() == null || teacher.getTeacherId().isEmpty()) {
                return Result.error("工号不能为空");
            }
            boolean success = teacherService.update(teacher);
            if (success) {
                return Result.success();
            } else {
                return Result.error("更新失败");
            }
        } catch (Exception e) {
            logger.error("更新教师失败", e);
            return Result.error("更新失败");
        }
    }

    /**
     * 删除教师
     */
    @DeleteMapping("/{teacherId}")
    public Result<Void> delete(@PathVariable String teacherId) {
        try {
            boolean success = teacherService.delete(teacherId);
            if (success) {
                return Result.success();
            } else {
                return Result.error("删除失败");
            }
        } catch (Exception e) {
            logger.error("删除教师失败", e);
            return Result.error("删除失败，可能存在关联课程");
        }
    }
}
