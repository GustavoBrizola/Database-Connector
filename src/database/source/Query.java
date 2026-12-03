package database.source;

import java.util.Collection;

public class Query implements QueryCommand
{ 
    // Singleton pattern
    protected Query() {}
    private static Query query;
    protected static Query GetInstance()
    {
        if(query == null) synchronized(Query.class) {query = new Query();}
        return query;
    }

    
    // Variables
    private String sqlquery;
    
    // Getters and Setters
    protected void SetQuery(String query) {this.sqlquery = query;}
    public String GetQuery() {return this.sqlquery;}

    public Query CreateSQL() {SetQuery(null); return this;}

    public void QueryRun(boolean terminal) {QueryRun.GetInstance().RunQuery(terminal);}

    @Override
    public QueryCommand Select(String... data) {return null;}

    @Override
    public QueryCommand Create(Collection<?> data) {return this;}

    @Override
    public QueryCommand insert(Collection<?> data) {return this;}

    @Override
    public QueryCommand Update(Collection<?> data) {return this;}
    // Replace the ? with data
    // Also add to query in case of not null
    // So repetitive code in multiple functions is avoided
    // private void BuildQuery(String statement, Collection<?> data)
    // {
    //     if(data == null) return;
    //     statement+=" ? ";
    //     String placement = statement.replaceFirst("\\?", data);
    //     // Prevents 'null' literally appearing on string
    //     if(GetQuery() == null) 
    //     {
    //     SetQuery(placement);
    //     return;
    // }
    // SetQuery(GetQuery()+placement);

}