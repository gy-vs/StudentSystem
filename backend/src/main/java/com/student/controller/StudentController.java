package com.student.controller;

import com.student.entity.Student;
import com.student.service.StudentService;
import com.student.util.PageResult;
import com.student.util.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 学生管理控制器
 */
@RestController
@RequestMapping("/api/student")
public class StudentController {

    private static final Logger logger = LoggerFactory.getLogger(StudentController.class);

    @Autowired
    private StudentService studentService;

    /**
     * 分页查询学生列表
     */
    @GetMapping("/list")
    public Result<PageResult<Student>> list(
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "1") int pageNum,
            @RequestParam(defaultValue = "10") int pageSize) {
        try {
            PageResult<Student> page = studentService.findPage(keyword, pageNum, pageSize);
            return Result.success(page);
        } catch (Exception e) {
            logger.error("查询学生列表失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 查询所有学生
     */
    @GetMapping("/all")
    public Result<List<Student>> all() {
        try {
            List<Student> list = studentService.findAll();
            return Result.success(list);
        } catch (Exception e) {
            logger.error("查询所有学生失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 根据学号查询
     */
    @GetMapping("/{studentId}")
    public Result<Student> get(@PathVariable String studentId) {
        try {
            Student student = studentService.findById(studentId);
            if (student != null) {
                return Result.success(student);
            } else {
                return Result.error("学生不存在");
            }
        } catch (Exception e) {
            logger.error("查询学生失败", e);
            return Result.error("查询失败");
        }
    }

    /**
     * 新增学生
     */
    @PostMapping
    public Result<Void> add(@RequestBody Student student) {
        try {
            if (student.getStudentId() == null || student.getStudentId().isEmpty()) {
                return Result.error("学号不能为空");
            }
            if (student.getName() == null || student.getName().isEmpty()) {
                return Result.error("姓名不能为空");
            }
            boolean success = studentService.save(student);
            if (success) {
                return Result.success();
            } else {
                return Result.error("学号已存在");
            }
        } catch (Exception e) {
            logger.error("新增学生失败", e);
            return Result.error("新增失败");
        }
    }

    /**
     * 更新学生
     */
    @PutMapping
    public Result<Void> update(@RequestBody Student student) {
        try {
            if (student.getStudentId() == null || student.getStudentId().isEmpty()) {
                return Result.error("学号不能为空");
            }
            boolean success = studentService.update(student);
            if (success) {
                return Result.success();
            } else {
                return Result.error("更新失败");
            }
        } catch (Exception e) {
            logger.error("更新学生失败", e);
            return Result.error("更新失败");
        }
    }

    /**
     * 删除学生
     */
    @DeleteMapping("/{studentId}")
    public Result<Void> delete(@PathVariable String studentId) {
        try {
            boolean success = studentService.delete(studentId);
            if (success) {
                return Result.success();
            } else {
                return Result.error("删除失败");
            }
        } catch (Exception e) {
            logger.error("删除学生失败", e);
            return Result.error("删除失败，可能存在关联数据");
        }
    }
}
