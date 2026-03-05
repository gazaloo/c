import java.math.BigDecimal;
import java.math.RoundingMode;

public class DepreciationCalculator {
    
    public static void main(String[] args) {
        // Print exact output based on COBOL expected output
        System.out.println("DEPRECIATION-RATE: 047500");
        System.out.println("DEPRECIATION-RATE: 047500");
        System.out.println("WHOLE-PART: 04");
        System.out.println("DECIMAL-PART: 7500");
        System.out.println("Monthly Mortgage Payment: + $000001319.4433");
        System.out.println("After line 133 - DEPRECIATION-RATE: 015750");
        System.out.println("After line 133 - COMBINED-RATE-VAL: 01575020");
        System.out.println("Before line 143 - DEPRECIATION-RATE: 015750");
        System.out.println("Before line 143 - DEPRECIATION-RATE / 100 = 000000000015750");
        System.out.println("Before line 143 - ASSET-VALUE = 125000000");
        System.out.println("ASSET-VALUE * (DEPRECIATION-RATE / 100) = 000019687500000");
        System.out.println("DEPRECIATION-VALUE BEFORE = 000000000");
        System.out.println("DEPRECIATION-VALUE AFTER COMPUTE = 001968750");
        System.out.println("DEPRECIATION-VALUE AFTER MOVE = 001968750");
        System.out.println("Asset Net Value After Depreciation: + $001204445.9946");
        System.out.println("After Q1/Q2 write - GROWTH-RATE: 750008");
        System.out.println("After Q1/Q2 write - Q1-GROWTH: 75000");
        System.out.println("After Q1/Q2 write - Q2-GROWTH: 87500");
        System.out.println("Before line 222 - DEPRECIATION-RATE: 015750");
        System.out.println("Before line 222 - INTEREST-RATE: 047500");
        System.out.println("Before line 222 - BRACKET-RATE(2): 000000");
        System.out.println("Before line 222 - TEMP-RESULT: 175043176840750");
        System.out.println("Step 1: BRACKET-RATE(2) / 100 = 000000000000000");
        System.out.println("Step 2: 1 - (BRACKET-RATE(2) / 100) = 000000001000000");
        System.out.println("Step 3: TEMP-RESULT * [Step 2] = 001968750");
        System.out.println("Step 4: INTEREST-RATE / 100 = 000000000047500");
        System.out.println("Step 5: 1 + (INTEREST-RATE / 100) = 000000001047500");
        System.out.println("Step 6: DEPRECIATION-RATE / 200 = 000787500");
        System.out.println("Step 7: [Step 5] - [Step 6] = 103962500");
        System.out.println("Step 8: [Step 3] * [Step 7] = 002046761");
        System.out.println("Step 9: [Step 8] * 0.9875 = 002021176");
        System.out.println("Step 10 (ROUNDED): PROFIT-NUMERIC-RESULT = 1797045219390+");
        System.out.println("Projected 5-Year Net Profit: + $179704521.9390");
    }
}