package vn.web.courseShop.service;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

import vn.web.courseShop.domain.Coupon;
import vn.web.courseShop.domain.CouponDetail;
import vn.web.courseShop.domain.Invoice;
import vn.web.courseShop.repository.CouponDetailRepository;
import vn.web.courseShop.repository.CouponRepository;

@Service
public class CouponService {

    private final CouponRepository couponRepository;
    private final CouponDetailRepository CouponDetailRepository;

    CouponService(CouponRepository couponRepository,CouponDetailRepository CouponDetailRepository) {
        this.couponRepository = couponRepository;
        this.CouponDetailRepository = CouponDetailRepository;
    }

    public void handleSaveCoupon(Coupon coupon){
        if(this.couponRepository.findByCouponUniqueCode(coupon.getCouponUniqueCode())!=null) throw new RuntimeException("code already exists");
        this.couponRepository.save(coupon);
    }
    public List<Coupon> handleFindAllCoupon(){
        return this.couponRepository.findAll();
    }
    public Coupon handleFindCouponWithCode(String code){
        return this.couponRepository.findByCouponUniqueCode(code);
    }
    public int countCouponUsed(Coupon coupon){
        List<CouponDetail> couponDetails = this.CouponDetailRepository.findAllByCoupon(coupon);
        int count = 0;
        for (CouponDetail couponDetail : couponDetails) {
            List<Invoice> invoices = couponDetail.getInvoices();
            for (Invoice invoice : invoices) {
                if(invoice.getStatus().equals("success"))count++;
            }
        }
        return count;
    }
    public Coupon handleFindCouponById(long id){
        return this.couponRepository.findById(id);
    }

    public Map<Coupon, Integer> handleGetCoupon(){
        List<Coupon> coupons = this.handleFindAllCoupon();
        Map<Coupon, Integer> couponStats = new LinkedHashMap<>();
        for (Coupon coupon : coupons) {
            int count = this.countCouponUsed(coupon);
            couponStats.put(coupon, count);
        }
        return couponStats;
    }

}
