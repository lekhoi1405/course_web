package vn.web.courseShop.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import vn.web.courseShop.domain.Coupon;
import vn.web.courseShop.domain.CouponDetail;
@Repository
public interface CouponDetailRepository extends JpaRepository<CouponDetail,Long>{
    List<CouponDetail> findAllByCoupon(Coupon coupon);
    
} 
