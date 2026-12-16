package java_algorithm_assignment_01;

import java.util.Arrays;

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
        Arrays.sort(arr);
        int out = findMissing(arr);
        int sG1 = stretchGoalOne(arr, 4);
        System.out.println(out);
        System.out.println(sG1);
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
}
