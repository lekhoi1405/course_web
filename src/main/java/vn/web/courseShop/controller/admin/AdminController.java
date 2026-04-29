package vn.web.courseShop.controller.admin;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import vn.web.courseShop.domain.Account;
import vn.web.courseShop.domain.Coupon;
import vn.web.courseShop.domain.Course;
import vn.web.courseShop.domain.dto.CourseDTO;
import vn.web.courseShop.repository.CouponDetailRepository;
import vn.web.courseShop.repository.CouponRepository;
import vn.web.courseShop.service.AccountService;
import vn.web.courseShop.service.CouponService;
import vn.web.courseShop.service.CourseService;

@Controller
public class AdminController {

    private final CouponRepository couponRepository;

    private final CouponService couponService;


    private final CourseService courseService;

    private final AccountService accountService;

    AdminController(AccountService accountService, CourseService courseService, CouponService couponService, CouponRepository couponRepository) {
        this.accountService = accountService;
        this.courseService = courseService;
        this.couponService = couponService;
        this.couponRepository = couponRepository;
    }

    @GetMapping("/admin")
    public String handleGetAccountPage(Model model){
        List<Account> accounts= this.accountService.handleGetAllAccount();
        model.addAttribute("list",accounts);
        model.addAttribute("activePage", "account");
        return "admin/dashboard/AdminAccounts";
    }

    @PostMapping("/admin/account/lock/{id}")
    public String handleLockAccount(@PathVariable long id){
        Account account = this.accountService.handleGetAccountById(id);
        account.setStatus(false);
        this.accountService.handleSaveAccount(account);
        return "redirect:/admin";
    }

    @PostMapping("/admin/account/unlock/{id}")
    public String handleUnLockAccount(@PathVariable long id){
        Account account = this.accountService.handleGetAccountById(id);
        account.setStatus(true);
        this.accountService.handleSaveAccount(account);
        return "redirect:/admin";
    }

    @GetMapping("/admin/account/profile/{id}")
    public String handleContinueLearn(Model model, @PathVariable long id){
        Account account = this.accountService.handleGetAccountById(id);
        model.addAttribute("account", account);
        model.addAttribute("activePage", "account");
        return "admin/client/ClientProfile";
    }

    @GetMapping("/admin/course")
    public String handleGetCoursePage(Model model){
        List<Course> pendingCourse = this.courseService.handleFindAllCourseByStatus("pending");
        model.addAttribute("pendingCount", pendingCourse.size());
        model.addAttribute("pendingCourse",pendingCourse);
        List<Course> allCourses = this.courseService.handleFindAllLockedAndPublishCourse();
        model.addAttribute("allCourse", allCourses);
        model.addAttribute("activePage", "course");
        return "admin/dashboard/AdminCourses";
    }

    @PostMapping("/admin/course/approve/{id}")
    public String handleApproveCourse(@PathVariable long id){
        Course Course = this.courseService.handleGetCourseById(id); 
        Course.setStatus("published");
        this.courseService.handleSaveCourse(Course);
        return "redirect:/admin/course";
    }

    @PostMapping("/admin/course/reject/{id}")
    public String handleRejectCourse(@PathVariable long id){
        Course Course = this.courseService.handleGetCourseById(id); 
        Course.setStatus("reject");
        this.courseService.handleSaveCourse(Course);
        return "redirect:/admin/course";
    }

    @PostMapping("/admin/course/lock/{id}")
    public String handleLockCourse(@PathVariable long id){
        Course Course = this.courseService.handleGetCourseById(id); 
        Course.setStatus("locked");
        this.courseService.handleSaveCourse(Course);
        return "redirect:/admin/course";
    }

    @GetMapping("/admin/course/view/{id}")
    public String handleGetCourseView(@PathVariable long id, Model model){
        Course course = this.courseService.handleFindCourseById(id);
        CourseDTO courseDTO = new CourseDTO();
        courseDTO = this.courseService.handleConvertCourseBasicToCourseDTO(course,courseDTO);
        model.addAttribute("courseDTO", courseDTO);
        model.addAttribute("activePage", "course");
        return "admin/course/Course_Basic";
    }

    @GetMapping("/admin/course/view/curriculum/{id}")
    public String handleGetCourseViewCurriculum(@PathVariable long id, Model model){
        Course course = this.courseService.handleFindCourseById(id);
        CourseDTO courseDTO = new CourseDTO();
        courseDTO = this.courseService.handleConvertCourseCurriculumToCourseDTO(courseDTO, course);
        model.addAttribute("courseDTO", courseDTO);
        model.addAttribute("activePage", "course");
        return "admin/course/Course_Curriculum";
    }

    @GetMapping("/admin/course/view/settings/{id}")
    public String handleGetCourseViewSettings(@PathVariable long id, Model model){
        Course course = this.courseService.handleFindCourseById(id);
        CourseDTO courseDTO = new CourseDTO();
        courseDTO = this.courseService.handleConvertCourseSettingToCourseDTO(course, courseDTO);
        model.addAttribute("courseDTO", courseDTO);
        model.addAttribute("activePage", "course");
        return "admin/course/Course_Settings";
    }

    @GetMapping("/admin/promotion")
    public String handleGetPromotion(Model model){
        Map<Coupon, Integer> couponStats = this.couponService.handleGetCoupon();
        model.addAttribute("couponMap", couponStats);
        model.addAttribute("activePage", "promotion");
        return "admin/dashboard/AdminPromotions";
    }

    @GetMapping("/admin/promotion/create")
    public String handleCreatePromotion(Model model){
        model.addAttribute("coupon",new Coupon());
        model.addAttribute("activePage", "promotion");
        return "admin/dashboard/AdminCreateVoucher";
    }

    @PostMapping("/admin/promotion/create")
    public String handleCreateCoupon(@ModelAttribute Coupon coupon,RedirectAttributes redirectAttributes){
        try {
            coupon.setStatus("inactive");
            this.couponService.handleSaveCoupon(coupon);
            redirectAttributes.addFlashAttribute("success", "create promotion successfully");
        } catch (RuntimeException e) {
        redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/promotion"; 
    }

    @PostMapping("/admin/promotion/active/{id}")
    public String handleActivePromotion(@PathVariable long id){ 
        Coupon coupon = this.couponService.handleFindCouponById(id);
        coupon.setStatus("active");
        this.couponRepository.save(coupon);
        return "redirect:/admin/promotion";
    }
}
