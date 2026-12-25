package com.dchoc.amagicbox;

/* JADX INFO: loaded from: classes.dex */
public class FederalJob {
    private Command command;
    private String jsonInput;

    public enum Command {
        START_SESSION,
        TRACK_PURCHASE
    }

    public String toString() {
        return "FederalJob [command=" + this.command + ", jsonInput=" + this.jsonInput + "]";
    }

    public Command getCommand() {
        return this.command;
    }

    public void setCommand(Command command) {
        this.command = command;
    }

    public String getJsonInput() {
        return this.jsonInput;
    }

    public void setJsonInput(String jsonInput) {
        this.jsonInput = jsonInput;
    }
}
