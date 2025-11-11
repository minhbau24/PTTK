package org.example.pttk.model;

public class SupplierStatistics extends Supplier{
    private int tongSoLuongNhap;
    private float tongTien;

    public SupplierStatistics() {
        super();
    }

    public int getTongSoLuongNhap() {
        return tongSoLuongNhap;
    }

    public void setTongSoLuongNhap(int tongSoLuongNhap) {
        this.tongSoLuongNhap = tongSoLuongNhap;
    }

    public float getTongTien() {
        return tongTien;
    }

    public void setTongTien(float tongTien) {
        this.tongTien = tongTien;
    }
}
