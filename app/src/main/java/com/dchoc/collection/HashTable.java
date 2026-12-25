package com.dchoc.collection;

/* JADX INFO: loaded from: classes.dex */
public class HashTable {
    public static final int HASH_VALUE = Integer.MAX_VALUE;
    public static final float LOAD_FACTOR = 0.75f;
    private HashTableNode[] mNodes;
    private int mSize = 0;
    private int mThreshold;

    public HashTable(int i) {
        this.mNodes = new HashTableNode[i];
        this.mThreshold = (int) (i * 0.75f);
    }

    private void rehash() {
        HashTableNode[] hashTableNodeArr = this.mNodes;
        int length = (hashTableNodeArr.length * 2) + 1;
        this.mNodes = new HashTableNode[length];
        this.mThreshold = (int) (length * 0.75f);
        for (HashTableNode hashTableNode : hashTableNodeArr) {
            while (hashTableNode != null) {
                HashTableNode next = hashTableNode.getNext();
                int hash = (hashTableNode.getHash() & Integer.MAX_VALUE) % this.mNodes.length;
                hashTableNode.setNext(this.mNodes[hash]);
                this.mNodes[hash] = hashTableNode;
                hashTableNode = next;
            }
        }
    }

    public HashTableNode add(int i, Object obj) {
        if (obj == null) {
            return null;
        }
        int length = (Integer.MAX_VALUE & i) % this.mNodes.length;
        for (HashTableNode next = this.mNodes[length]; next != null; next = next.getNext()) {
            if (next.getHash() == i && next.getKey() == i) {
                next.setValue(obj);
                return next;
            }
        }
        if (this.mSize >= this.mThreshold) {
            rehash();
            return add(i, obj);
        }
        HashTableNode hashTableNodeCreateNode = createNode(i, i, obj);
        hashTableNodeCreateNode.setNext(this.mNodes[length]);
        this.mNodes[length] = hashTableNodeCreateNode;
        this.mSize++;
        return hashTableNodeCreateNode;
    }

    public HashTableNode add(Object obj, Object obj2) {
        return add(obj.hashCode(), obj2);
    }

    public boolean contains(Object obj) {
        if (obj == null || this.mSize == 0) {
            return false;
        }
        for (int i = 0; i < this.mNodes.length; i++) {
            for (HashTableNode next = this.mNodes[i]; next != null; next = next.getNext()) {
                if (next.getValue().equals(obj)) {
                    return true;
                }
            }
        }
        return false;
    }

    protected HashTableNode createNode(int i, int i2, Object obj) {
        return new HashTableNode(i, i2, obj);
    }

    public Object get(int i) {
        HashTableNode node = getNode(i);
        if (node != null) {
            return node.getValue();
        }
        return null;
    }

    public Object get(Object obj) {
        return get(obj.hashCode());
    }

    public HashTableNode getNode(int i) {
        if (this.mSize == 0) {
            return null;
        }
        for (HashTableNode next = this.mNodes[(Integer.MAX_VALUE & i) % this.mNodes.length]; next != null; next = next.getNext()) {
            if (next.getKey() == i) {
                return next;
            }
        }
        return null;
    }

    public HashTableNode[] getNodes() {
        return this.mNodes;
    }

    public boolean isEmpty() {
        return this.mSize == 0;
    }

    public void remove(int i) {
        if (this.mSize == 0) {
            return;
        }
        int length = (Integer.MAX_VALUE & i) % this.mNodes.length;
        HashTableNode hashTableNode = null;
        for (HashTableNode next = this.mNodes[length]; next != null; next = next.getNext()) {
            if (next.getHash() == i && next.getKey() == i) {
                if (hashTableNode != null) {
                    hashTableNode.setNext(next.getNext());
                } else {
                    this.mNodes[length] = next.getNext();
                }
                this.mSize--;
            }
            hashTableNode = next;
        }
    }

    public void remove(Object obj) {
        remove(obj.hashCode());
    }

    public int size() {
        return this.mSize;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("{");
        boolean z = true;
        for (int i = 0; i < this.mNodes.length; i++) {
            for (HashTableNode next = this.mNodes[i]; next != null; next = next.getNext()) {
                if (z) {
                    z = false;
                } else {
                    stringBuffer.append(", ");
                }
                stringBuffer.append("[").append(next.getKey()).append(", ").append(next.getValue()).append("]");
            }
        }
        stringBuffer.append("}");
        return stringBuffer.toString();
    }
}
