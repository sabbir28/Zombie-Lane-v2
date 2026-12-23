package com.dchoc.idead.servlets;

import com.dchoc.idead.GameEngine;
import com.dchoc.idead.items.GiftItem;
import com.dchoc.idead.player.NeighborGift;
import com.dchoc.idead.player.NeighborProfile;
import com.dchoc.parser.IParser;

/* JADX INFO: loaded from: classes.dex */
public class SendGift extends ServletRequestWithXml {
    public static final String ELEMENT_SUCCESS = "success";
    private NeighborGift mGift;
    private boolean mSucceed;

    public SendGift() {
        super(Servlets.SEND_GIFT, true);
    }

    @Override // com.dchoc.idead.servlets.ServletRequest
    public void debug(String str) {
    }

    @Override // com.dchoc.idead.servlets.ServletRequestWithXml, com.dchoc.parser.IParserHandler
    public void endDocument(IParser iParser) {
        if (this.mSucceed) {
            this.mGift.setStatus(4);
            this.mGift.setCountdown(0L);
        }
        GameEngine.getInstance().setGetTimers();
    }

    @Override // com.dchoc.idead.servlets.ServletRequestWithXml
    public void endElement(IParser iParser, String str, String str2) {
        if (str.equals("success")) {
            this.mSucceed = str2.equals(this.mGift.getNeighbor().getUserID());
        }
    }

    public void init(NeighborGift neighborGift) {
        clearParameters();
        this.mGift = neighborGift;
        this.mSucceed = false;
        NeighborProfile neighbor = this.mGift.getNeighbor();
        GiftItem giftItem = this.mGift.getGiftItem();
        addParameter(Servlets.PARAMETER_NEIGHBORS, neighbor.getUserID());
        addParameter("gift", Integer.toString(giftItem.getID()));
    }

    public boolean isSucceed() {
        return this.mSucceed;
    }
}
