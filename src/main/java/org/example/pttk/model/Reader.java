package org.example.pttk.model;

public class Reader extends User{
    private int readerCardId;
    public Reader(){
        super();
    }

    public int getReaderCardId() {
        return readerCardId;
    }

    public void setReaderCardId(int readerCardId) {
        this.readerCardId = readerCardId;
    }
}
