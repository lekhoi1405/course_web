package vn.web.courseShop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import vn.web.courseShop.domain.Coupon;
@Repository
public interface CouponRepository extends JpaRepository<Coupon,Long>{
    Coupon findByCouponUniqueCode(String code);
    Coupon findById(long id);
} 
