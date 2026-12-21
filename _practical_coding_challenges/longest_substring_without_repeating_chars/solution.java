class Solution {
    public int lengthOfLongestSubstring(String s) {
        StringBuilder sb = new StringBuilder(s);
        HashSet<String> set = new HashSet<>();
        if(s.chars().count() == 0) {return 0;}
        int longestStr = 0;

        /*
            create int longestStr;

            incrament through the string from i to j
            check current substring s(i, j) for duplicates via the stream API

            if the current string contains no duplicates, add it to the map
                check the length of the current substring
                if the length is larger than longestStr, 
                    set longestStr = currentStr.length;
            if the map contains the current substring, move on without adding
            if the current string contains duplicates, increment i by 1

        */
        if(sb.chars().distinct().count() == sb.chars().count()) {
            return (int)sb.chars().count();
        }


        //boolean hasDuplicates = Arrays.stream(arr).distinct().count() < arr.length;
        for(int i = 0; i < s.length(); i++) {
            for(int j = i; j <= s.length(); j++) {
                String tmp = sb.substring(i, j);
                boolean allUniqueChars = (tmp.chars().distinct().count() == tmp.chars().count());
                boolean isLongerSubStr = ((int)tmp.chars().distinct().count() > longestStr);
                if(allUniqueChars) {
                    longestStr = (tmp.chars().count() > longestStr) ? (int)tmp.chars().distinct().count() : longestStr;
                } else {
                    break;
                }
            }
        }

        return longestStr;
    }
}