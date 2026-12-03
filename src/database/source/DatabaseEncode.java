package database.source;

public class DatabaseEncode 
{
    public String Encode(String input)
    {
        // Checks null
        if(input == null || input.length() == 0) return "";

        // Determine values
        StringBuilder sb = new StringBuilder();

        char[] inputChars = input.toCharArray();
        char prevChar = 0;
        int counter = 0;

        // Iterate inputs
        for(char c:inputChars)
        {
            if(c == prevChar)
            {
                counter++;
            }
            else if(prevChar != 0)
            {
                sb.append(counter).append(prevChar);
            }

            prevChar = c;
            counter = 1;
        }

        sb.append(counter).append(prevChar);
        return sb.toString();
    }

    public static void main(String[] args)
    {
        
        // System.out.println(Encode("aabbcc"));
    }
    
}
