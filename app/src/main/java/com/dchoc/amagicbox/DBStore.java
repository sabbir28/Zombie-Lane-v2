package com.dchoc.amagicbox;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.database.sqlite.SQLiteQueryBuilder;
import android.provider.BaseColumns;
import android.util.Log;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DBStore {
    private static final String AND = " and ";
    private static final String BETWEEN = " between ";
    private static final String PLACEHOLDER = " ? ";
    private static DBStore dbStore;
    private SQLiteDatabase db;

    public interface EventTbl extends BaseColumns {
        public static final String PARAMETERS = "parameters";
        public static final String TBL_NAME = "crm_events";
        public static final String TIMESTAMP = "timestamp";
    }

    private DBStore(Context c) {
        this.db = new DBHelper(c).getWritableDatabase();
    }

    protected static synchronized DBStore getInstance(Context c) {
        if (dbStore == null) {
            dbStore = new DBStore(c);
        }
        return dbStore;
    }

    protected void insertEvents(Event event) {
        try {
            ContentValues cVals = new ContentValues();
            cVals.put("timestamp", Integer.valueOf(event.getTimestamp()));
            cVals.put(EventTbl.PARAMETERS, event.getParams());
            this.db.insert(EventTbl.TBL_NAME, null, cVals);
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in insertEvents(), cause: " + e, e);
            }
        }
    }

    protected List<Event> getEvents(int limit) {
        List<Event> eventList = new ArrayList<>();
        Cursor cursor = null;
        try {
            try {
                SQLiteQueryBuilder qb = new SQLiteQueryBuilder();
                qb.setTables(EventTbl.TBL_NAME);
                cursor = qb.query(this.db, null, null, null, null, null, "_id", String.valueOf(limit));
                if (cursor != null && cursor.moveToFirst()) {
                    do {
                        Event event = new Event();
                        event.setId(cursor.getInt(cursor.getColumnIndex("_id")));
                        event.setTimestamp(cursor.getInt(cursor.getColumnIndex("timestamp")));
                        event.setParams(cursor.getString(cursor.getColumnIndex(EventTbl.PARAMETERS)));
                        eventList.add(event);
                    } while (cursor.moveToNext());
                } else if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, "no Events");
                }
            } catch (Exception e) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Error in getEvents(), cause: " + e, e);
                }
            }
            return eventList;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    private void vaccumDB() {
        this.db.execSQL("VACUUM");
    }

    protected int getAllEventsCount() {
        int count = 0;
        Cursor cursor = null;
        try {
            SQLiteQueryBuilder qb = new SQLiteQueryBuilder();
            qb.setTables(EventTbl.TBL_NAME);
            cursor = qb.query(this.db, null, null, null, null, null, "_id", null);
            count = cursor.getCount();
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in getAllEventsCount(), cause: " + e, e);
            }
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
        return count;
    }

    private int getMinEventsId() {
        int minId = 0;
        Cursor cursor = null;
        try {
            SQLiteQueryBuilder qb = new SQLiteQueryBuilder();
            qb.setTables(EventTbl.TBL_NAME);
            cursor = qb.query(this.db, new String[]{"_id"}, null, null, null, null, "_id", "1");
            if (cursor != null && cursor.moveToFirst()) {
                minId = cursor.getInt(cursor.getColumnIndex("_id"));
            }
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in getMinEventsId(), cause: " + e, e);
            }
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
        return minId;
    }

    protected void deleteEvents(int limit) {
        try {
            int startId = getMinEventsId();
            int endId = (startId + limit) - 1;
            int rowsDeleted = this.db.delete(EventTbl.TBL_NAME, "_id between  ?  and  ? ", new String[]{String.valueOf(startId), String.valueOf(endId)});
            if (AMagicBox.logEnabled) {
                if (rowsDeleted > 0) {
                    Log.d(AMagicBox.TAG, rowsDeleted + " rows are deleted..");
                } else {
                    Log.w(AMagicBox.TAG, rowsDeleted + " rows are deleted, there might be problem in deleting..");
                }
            }
            vaccumDB();
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in deleteEvents(), cause: " + e, e);
            }
        }
    }

    protected void deleteAll() {
        try {
            int rowsDeleted = this.db.delete(EventTbl.TBL_NAME, null, null);
            if (AMagicBox.logEnabled) {
                if (rowsDeleted > 0) {
                    Log.d(AMagicBox.TAG, rowsDeleted + " rows are deleted..");
                } else {
                    Log.w(AMagicBox.TAG, rowsDeleted + " rows are deleted, there might be problem in deleting..");
                }
            }
            vaccumDB();
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in deleteEvents(), cause: " + e, e);
            }
        }
    }

    private static final class DBHelper extends SQLiteOpenHelper {
        public static final String DB_NAME = "aMagicBox.db";
        protected static final int DB_VERSION = 1;
        private static final String EVENT_TBL_CREATE = "CREATE TABLE crm_events (_id INTEGER PRIMARY KEY AUTOINCREMENT, timestamp TEXT NOT NULL, parameters);";

        DBHelper(Context context) {
            super(context, DB_NAME, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase db) {
            if (AMagicBox.logEnabled) {
                Log.v(AMagicBox.TAG, "creating the tables...");
            }
            db.execSQL(EVENT_TBL_CREATE);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
            if (AMagicBox.logEnabled) {
                Log.v(AMagicBox.TAG, "upgrading the DB to version-1....");
            }
            db.execSQL("DROP TABLE IF EXISTS crm_events");
            onCreate(db);
        }
    }
}
