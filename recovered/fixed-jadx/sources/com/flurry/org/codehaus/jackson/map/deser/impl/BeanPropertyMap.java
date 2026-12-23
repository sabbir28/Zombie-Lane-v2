package com.flurry.org.codehaus.jackson.map.deser.impl;

import com.flurry.org.codehaus.jackson.map.deser.SettableBeanProperty;
import java.util.Collection;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class BeanPropertyMap {
    private final Bucket[] _buckets;
    private final int _hashMask;
    private final int _size;

    private static final class Bucket {
        public final String key;
        public final Bucket next;
        public final SettableBeanProperty value;

        public Bucket(Bucket bucket, String str, SettableBeanProperty settableBeanProperty) {
            this.next = bucket;
            this.key = str;
            this.value = settableBeanProperty;
        }
    }

    private static final class IteratorImpl implements Iterator<SettableBeanProperty> {
        private final Bucket[] _buckets;
        private Bucket _currentBucket;
        private int _nextBucketIndex;

        public IteratorImpl(Bucket[] bucketArr) {
            int i;
            this._buckets = bucketArr;
            int length = this._buckets.length;
            int i2 = 0;
            while (i2 < length) {
                i = i2 + 1;
                Bucket bucket = this._buckets[i2];
                if (bucket != null) {
                    this._currentBucket = bucket;
                    this._nextBucketIndex = i;
                }
                i2 = i;
            }
            i = i2;
            this._nextBucketIndex = i;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this._currentBucket != null;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public SettableBeanProperty next() {
            Bucket bucket = this._currentBucket;
            if (bucket == null) {
                throw new NoSuchElementException();
            }
            Bucket bucket2 = bucket.next;
            while (bucket2 == null && this._nextBucketIndex < this._buckets.length) {
                Bucket[] bucketArr = this._buckets;
                int i = this._nextBucketIndex;
                this._nextBucketIndex = i + 1;
                bucket2 = bucketArr[i];
            }
            this._currentBucket = bucket2;
            return bucket.value;
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }

    public BeanPropertyMap(Collection<SettableBeanProperty> collection) {
        this._size = collection.size();
        int iFindSize = findSize(this._size);
        this._hashMask = iFindSize - 1;
        Bucket[] bucketArr = new Bucket[iFindSize];
        for (SettableBeanProperty settableBeanProperty : collection) {
            String name = settableBeanProperty.getName();
            int iHashCode = name.hashCode() & this._hashMask;
            bucketArr[iHashCode] = new Bucket(bucketArr[iHashCode], name, settableBeanProperty);
        }
        this._buckets = bucketArr;
    }

    private SettableBeanProperty _findWithEquals(String str, int i) {
        for (Bucket bucket = this._buckets[i]; bucket != null; bucket = bucket.next) {
            if (str.equals(bucket.key)) {
                return bucket.value;
            }
        }
        return null;
    }

    private static final int findSize(int i) {
        int i2 = 2;
        while (i2 < (i <= 32 ? i + i : i + (i >> 2))) {
            i2 += i2;
        }
        return i2;
    }

    public Iterator<SettableBeanProperty> allProperties() {
        return new IteratorImpl(this._buckets);
    }

    public void assignIndexes() {
        int i = 0;
        Bucket[] bucketArr = this._buckets;
        int length = bucketArr.length;
        int i2 = 0;
        while (i2 < length) {
            Bucket bucket = bucketArr[i2];
            int i3 = i;
            while (bucket != null) {
                bucket.value.assignIndex(i3);
                bucket = bucket.next;
                i3++;
            }
            i2++;
            i = i3;
        }
    }

    public SettableBeanProperty find(String str) {
        int iHashCode = str.hashCode() & this._hashMask;
        Bucket bucket = this._buckets[iHashCode];
        if (bucket == null) {
            return null;
        }
        if (bucket.key == str) {
            return bucket.value;
        }
        do {
            bucket = bucket.next;
            if (bucket == null) {
                return _findWithEquals(str, iHashCode);
            }
        } while (bucket.key != str);
        return bucket.value;
    }

    public void remove(SettableBeanProperty settableBeanProperty) {
        Bucket bucket;
        String name = settableBeanProperty.getName();
        int iHashCode = name.hashCode() & (this._buckets.length - 1);
        boolean z = false;
        Bucket bucket2 = this._buckets[iHashCode];
        Bucket bucket3 = null;
        while (bucket2 != null) {
            if (z || !bucket2.key.equals(name)) {
                bucket = new Bucket(bucket3, bucket2.key, bucket2.value);
            } else {
                z = true;
                bucket = bucket3;
            }
            bucket2 = bucket2.next;
            bucket3 = bucket;
        }
        if (!z) {
            throw new NoSuchElementException("No entry '" + settableBeanProperty + "' found, can't remove");
        }
        this._buckets[iHashCode] = bucket3;
    }

    public void replace(SettableBeanProperty settableBeanProperty) {
        Bucket bucket;
        String name = settableBeanProperty.getName();
        int iHashCode = name.hashCode() & (this._buckets.length - 1);
        boolean z = false;
        Bucket bucket2 = this._buckets[iHashCode];
        Bucket bucket3 = null;
        while (bucket2 != null) {
            if (z || !bucket2.key.equals(name)) {
                bucket = new Bucket(bucket3, bucket2.key, bucket2.value);
            } else {
                z = true;
                bucket = bucket3;
            }
            bucket2 = bucket2.next;
            bucket3 = bucket;
        }
        if (!z) {
            throw new NoSuchElementException("No entry '" + settableBeanProperty + "' found, can't replace");
        }
        this._buckets[iHashCode] = new Bucket(bucket3, name, settableBeanProperty);
    }

    public int size() {
        return this._size;
    }
}
