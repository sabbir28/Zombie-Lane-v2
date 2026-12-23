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

    private static final class DBHelper extends SQLiteOpenHelper {
        public static final String DB_NAME = "aMagicBox.db";
        protected static final int DB_VERSION = 1;
        private static final String EVENT_TBL_CREATE = "CREATE TABLE crm_events (_id INTEGER PRIMARY KEY AUTOINCREMENT, timestamp TEXT NOT NULL, parameters);";

        DBHelper(Context context) {
            super(context, DB_NAME, (SQLiteDatabase.CursorFactory) null, 1);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            if (AMagicBox.logEnabled) {
                Log.v(AMagicBox.TAG, "creating the tables...");
            }
            sQLiteDatabase.execSQL(EVENT_TBL_CREATE);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            if (AMagicBox.logEnabled) {
                Log.v(AMagicBox.TAG, "upgrading the DB to version-1....");
            }
            sQLiteDatabase.execSQL("DROP TABLE IF EXISTS crm_events");
            onCreate(sQLiteDatabase);
        }
    }

    public interface EventTbl extends BaseColumns {
        public static final String PARAMETERS = "parameters";
        public static final String TBL_NAME = "crm_events";
        public static final String TIMESTAMP = "timestamp";
    }

    private DBStore(Context context) {
        this.db = new DBHelper(context).getWritableDatabase();
    }

    protected static synchronized DBStore getInstance(Context context) {
        if (dbStore == null) {
            dbStore = new DBStore(context);
        }
        return dbStore;
    }

    private int getMinEventsId() {
        int i = 0;
        Cursor cursorQuery = null;
        try {
            SQLiteQueryBuilder sQLiteQueryBuilder = new SQLiteQueryBuilder();
            sQLiteQueryBuilder.setTables(EventTbl.TBL_NAME);
            cursorQuery = sQLiteQueryBuilder.query(this.db, new String[]{"_id"}, null, null, null, null, "_id", "1");
            if (cursorQuery != null && cursorQuery.moveToFirst()) {
                i = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
            }
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in getMinEventsId(), cause: " + e, e);
            }
        } finally {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
        return i;
    }

    private void vaccumDB() {
        this.db.execSQL("VACUUM");
    }

    protected void deleteAll() {
        try {
            int iDelete = this.db.delete(EventTbl.TBL_NAME, null, null);
            if (AMagicBox.logEnabled) {
                if (iDelete > 0) {
                    Log.d(AMagicBox.TAG, iDelete + " rows are deleted..");
                } else {
                    Log.w(AMagicBox.TAG, iDelete + " rows are deleted, there might be problem in deleting..");
                }
            }
            vaccumDB();
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in deleteEvents(), cause: " + e, e);
            }
        }
    }

    protected void deleteEvents(int i) {
        try {
            int minEventsId = getMinEventsId();
            int iDelete = this.db.delete(EventTbl.TBL_NAME, "_id between  ?  and  ? ", new String[]{String.valueOf(minEventsId), String.valueOf((minEventsId + i) - 1)});
            if (AMagicBox.logEnabled) {
                if (iDelete > 0) {
                    Log.d(AMagicBox.TAG, iDelete + " rows are deleted..");
                } else {
                    Log.w(AMagicBox.TAG, iDelete + " rows are deleted, there might be problem in deleting..");
                }
            }
            vaccumDB();
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in deleteEvents(), cause: " + e, e);
            }
        }
    }

    protected int getAllEventsCount() {
        int count = 0;
        Cursor cursorQuery = null;
        try {
            SQLiteQueryBuilder sQLiteQueryBuilder = new SQLiteQueryBuilder();
            sQLiteQueryBuilder.setTables(EventTbl.TBL_NAME);
            cursorQuery = sQLiteQueryBuilder.query(this.db, null, null, null, null, null, "_id", null);
            count = cursorQuery.getCount();
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in getAllEventsCount(), cause: " + e, e);
            }
        } finally {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
        return count;
    }

    protected List<Event> getEvents(int i) {
        ArrayList arrayList = new ArrayList();
        Cursor cursor = null;
        try {
            try {
                SQLiteQueryBuilder sQLiteQueryBuilder = new SQLiteQueryBuilder();
                sQLiteQueryBuilder.setTables(EventTbl.TBL_NAME);
                Cursor cursorQuery = sQLiteQueryBuilder.query(this.db, null, null, null, null, null, "_id", String.valueOf(i));
                if (cursorQuery != null && cursorQuery.moveToFirst()) {
                    do {
                        Event event = new Event();
                        event.setId(cursorQuery.getInt(cursorQuery.getColumnIndex("_id")));
                        event.setTimestamp(cursorQuery.getInt(cursorQuery.getColumnIndex("timestamp")));
                        event.setParams(cursorQuery.getString(cursorQuery.getColumnIndex(EventTbl.PARAMETERS)));
                        arrayList.add(event);
                    } while (cursorQuery.moveToNext());
                } else if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, "no Events");
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Exception e) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Error in getEvents(), cause: " + e, e);
                }
                if (0 != 0) {
                    cursor.close();
                }
            }
            return arrayList;
        } catch (Throwable th) {
            if (0 != 0) {
                cursor.close();
            }
            throw th;
        }
    }

    protected void insertEvents(Event event) {
        try {
            ContentValues contentValues = new ContentValues();
            contentValues.put("timestamp", Integer.valueOf(event.getTimestamp()));
            contentValues.put(EventTbl.PARAMETERS, event.getParams());
            this.db.insert(EventTbl.TBL_NAME, null, contentValues);
        } catch (Exception e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, "Error in insertEvents(), cause: " + e, e);
            }
        }
    }
}
