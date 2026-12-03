package database.source;

import java.util.Collection;

public interface QueryCommand 
{
    QueryCommand Select(String... data);
    QueryCommand insert(Collection<?> data);
    QueryCommand Create(Collection<?> data);
    QueryCommand Update(Collection<?> data);
}
