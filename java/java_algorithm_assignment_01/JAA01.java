package java_algorithm_assignment_01;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.stream.Collectors;

public class JAA01 {
    // Sum of 1 to n minus all nums in array

    // Just sort and check diff between indices
    
    public static int findMissing(int[] arr){
        for(int i = 0; i < arr.length; i++){
            if (arr[i+1] - arr[i] > 1){
                return (int)arr[i]+1;
            }
        }
        return -1;
    }

    public static void main(String[] args){
        int[] arr = {13, 3, 7, 11, 4, 6, 2, 10, 9, 5, 8, 1};
        int[] arrB = {1,2,4,6};
        int[] arrC = {1,2,2,4};
        Arrays.sort(arr);
        int out = findMissing(arr);
        int sG1 = stretchGoalOne(arr, 4);
        int[] sG2 = stretchGoalTwo(arrB);
        int[] sG3 = stretchGoalThree(arrC);
        System.out.println(out);
        System.out.println(sG1);
        System.out.println(Arrays.toString(sG2));
        System.out.println(Arrays.toString(sG3));
        
    }

    public static int stretchGoalOne(int[] inArr, int start){
        int inArrLen = inArr.length;
        // Reach start val before processing
        int i = 0;
        while (inArr[i] != start){
            i++;
        }

        int truncLen = inArrLen - i;

        // Copy to another list (from idx of start val)
        int[] truncated = new int[truncLen];
        int j = 0;
        while (j < truncLen){
            truncated[j] = inArr[i];
            j++;
            i++;
        }

        // Then feed into findMissing.
        return findMissing(truncated);
    }

    public static int[] stretchGoalTwo(int[] inArr){
        // Start second run at the previous found value. Refeed into SG1
        int[] sg2 = new int[2];

        sg2[0] = findMissing(inArr);
        sg2[1] = stretchGoalOne(insertMissing(inArr, sg2[0]), sg2[0]);

        return sg2;
    }

    public static int[] insertMissing(int[] inArr, int missingVal){
        // Convert to ArrayList
        List<Integer> inArray = Arrays.stream(inArr).boxed().collect(Collectors.toList());

        for(int i = 0; i < inArray.size(); i++){
            if (inArray.get(i) == missingVal - 1){
                inArray.add(i+1, missingVal);
                break;
            }
        }

        return inArray.stream().mapToInt(Integer::intValue).toArray();
    }

    public static int[] stretchGoalThree(int[] inArr){
        int[] out = new int[2];
        // Run detectDuplicates
        out[0] = detectDuplicate(inArr);
        // Run findMissing
        out[1] = findMissing(inArr);

        return out;
    }

    public static int detectDuplicate(int[] inArr){
        HashMap<Integer,Integer> tally = new HashMap<>();
        int duplicate = 0;

        for(int i : inArr){
            if(!tally.containsKey(i)){
                tally.put(i, 1);
            } else {
                tally.put(i, tally.get(i)+1);
                duplicate = i;
            }
        }
        
        return duplicate;
    }
}
