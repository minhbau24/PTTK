package org.example.pttk.model;

import java.util.Date;

public class ReaderCard {
    private int id;
    private Date ngayTao;
    private Date ngayHetHan;
    private String trangThai;
    private int ReaderId;

    public ReaderCard() {
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(boolean disable) {
        if (disable && this.ngayHetHan != null && this.ngayHetHan.before(new Date())) {
            this.trangThai = "activity";
        } else {
            this.trangThai = "disable";
        }
    }

    public void setTrangThai() {
        if (this.ngayHetHan == null) {
            this.trangThai = "";
        }
        if (this.ngayHetHan.after(new Date())) {
            this.trangThai = "activity";
        } else {
            this.trangThai = "expired";
        }
    }

    public Date getNgayHetHan() {
        return ngayHetHan;
    }

    public void setNgayHetHan(Date ngayHetHan) {
        this.ngayHetHan = ngayHetHan;
    }

    public Date getNgayTao() {
        return ngayTao;
    }

    public void setNgayTao(Date ngayTao) {
        this.ngayTao = ngayTao;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getReaderId() {
        return ReaderId;
    }

    public void setReaderId(int ReaderId) {
        this.ReaderId = ReaderId;
    }
}
