package database.source;

import com.sun.jna.Library;
import com.sun.jna.Native;

public class QueryAntiInjection extends Query
{
    // Singleton pattern
    private QueryAntiInjection() {}
    private static QueryAntiInjection injection;
    protected static QueryAntiInjection GetInstance()
    {
        if(injection == null) synchronized(QueryAntiInjection.class) {injection = new QueryAntiInjection();}
        return injection;
    }
   
    // Define the Interface to match libinjection_sqli.h
    // Extending Library allow JNA use libinjection
    private interface LibInjection extends Library 
    {
        LibInjection INSTANCE = (LibInjection) Native.load("lib/libinjection.dylib", LibInjection.class);
        int libinjection_sqli(String input, int input_len, byte[] fingerprint);
    }

    // Checks for signs of injection
    public Boolean CheckSQL()
    {
        // libinjection uses an 8-char fingerprint
        byte[] fingerprint = new byte[8]; 

        // Call the C function
        int isSqli = LibInjection.INSTANCE.libinjection_sqli
        (
            Query.GetInstance().GetQuery(), 
            Query.GetInstance().GetQuery().length(), 
            fingerprint
        );

        // Returns boolean
        if(isSqli == 1) return true;
        else return false;
    }
}