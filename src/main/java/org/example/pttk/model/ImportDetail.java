package org.example.pttk.model;

public class ImportDetail {
    private int id;
    private int soLuong;
    private float donGia;
    private float tongTien;
    private DocumentImport documentImport;
    private Document document;

    public ImportDetail() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public float getDonGia() {
        return donGia;
    }

    public void setDonGia(float donGia) {
        this.donGia = donGia;
    }

    public float getTongTien() {
        return tongTien;
    }

    public void setTongTien(float tongTien) {
        this.tongTien = tongTien;
    }

    public DocumentImport getDocumentImport() {
        return documentImport;
    }

    public void setDocumentImport(DocumentImport documentImport) {
        this.documentImport = documentImport;
    }

    public Document getDocument() {
        return document;
    }

    public void setDocument(Document document) {
        this.document = document;
    }
}
