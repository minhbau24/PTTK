package org.example.pttk.model;

public class Staff extends User{
    private String maNV;
    private String chucVu;

    public Staff() {
        super();
    };

    public String getMaNV() {
        return maNV;
    }

    public void setMaNV(String maNV) {
        this.maNV = maNV;
    }

    public String getChucVu() {
        return chucVu;
    }

    public void setChucVu(String chucVu) {
        this.chucVu = chucVu;
    }
}
