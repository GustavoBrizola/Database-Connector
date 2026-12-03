package database.source;

public class DatabaseLog 
{
    // Singleton pattern
    protected DatabaseLog() {}
    private static DatabaseLog log;
    protected static DatabaseLog GetInstance()
    {
        if(log == null) synchronized(DatabaseLog.class) {log = new DatabaseLog();}
        return log;
    }

    StringBuilder nwBuilder = new StringBuilder();
        
}
