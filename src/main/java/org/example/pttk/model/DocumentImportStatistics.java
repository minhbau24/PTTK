package org.example.pttk.model;

import java.text.SimpleDateFormat;

public class DocumentImportStatistics extends DocumentImport {
    private float tongTien;
    private int tongSoLuongNhap;

    public DocumentImportStatistics() {
        super();
    }

    public float getTongTien() {
        return tongTien;
    }

    public void setTongTien(float tongTien) {
        this.tongTien = tongTien;
    }

    public int getTongSoLuongNhap() {
        return tongSoLuongNhap;
    }

    public void setTongSoLuongNhap(int tongSoLuongNhap) {
        this.tongSoLuongNhap = tongSoLuongNhap;
    }

    // Helper methods for JSP display
    public int getImportId() {
        return this.getId();
    }

    public String getImportDate() {
        if (this.getNgayNhap() != null) {
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
            return sdf.format(this.getNgayNhap());
        }
        return "";
    }

    public int getTotalQuantity() {
        return this.tongSoLuongNhap;
    }

    public double getTotalValue() {
        return this.tongTien;
    }

    public int getLibrarianId() {
        if (this.getLibrarian() != null) {
            return this.getLibrarian().getId();
        }
        return 0;
    }
}
