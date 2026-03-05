       IDENTIFICATION DIVISION.
       PROGRAM-ID. c.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       
       01  INPUT-DATA.
           05  MULTI-PURPOSE-FIELDS.
               10  PRINCIPAL-AMT        PIC 9(7)V99    VALUE 250000.00.
               10  INTEREST-RATE        PIC 9(2)V9(4)  VALUE 04.7500.
               10  LOAN-TERM-YEARS      PIC 99         VALUE 30.
           05  MULTI-PURPOSE-FIELDS-ALT REDEFINES MULTI-PURPOSE-FIELDS.
               10  RAW-BYTES            PIC X(15).
               10  RATE-COMPONENTS.
                   15  WHOLE-PART       PIC 99.
      *            15  FILLER           PIC X.
                   15  DECIMAL-PART     PIC 9(4).
               
       01  FINANCIAL-DATA.
           05  TAX-DATA.
               10  TAX-RATE             PIC 9(2)V9(4)  VALUE 22.5000.
               10  TAX-BRACKETS         OCCURS 3 TIMES.
                   15  BRACKET-RATE     PIC 9(2)V9(4).
           05  TAX-DATA-ALT REDEFINES TAX-DATA.
               10  FLAT-TAX-RATE        PIC 9(2)V9(4).
               10  LOCATION-MODIFIER    PIC S9(2)V9(4).
               10  TIERED-FLAG          PIC X.
               10  SPECIAL-HANDLING     PIC XX.
               10  FILLER               PIC X(10).
       
       01  ASSET-INFORMATION.
           05  ASSET-VALUE            PIC 9(7)V99    VALUE 1250000.00.
           05  DEPRECIATION-DATA.
               10  DEPRECIATION-RATE  PIC 9(2)V9(4)  VALUE 15.7500.
               10  DEPRECIATION-YEARS PIC 99         VALUE 20.
           05  ASSET-INFO-ALT REDEFINES DEPRECIATION-DATA.
               10  COMBINED-RATE-VAL  PIC 9(8).
               10  RATE-CATEGORY      PIC X.
       
       01  BUSINESS-METRICS.
           05  ANNUAL-REVENUE         PIC 9(8)V99    VALUE 75000000.00.
           05  EXPENSES-RATIO         PIC 9(2)V9(4)  VALUE 62.7500.
           05  GROWTH-RATE            PIC 9(2)V9(4)  VALUE 08.2500.
           05  QUARTER-BREAKDOWN REDEFINES GROWTH-RATE.
               10  Q1-GROWTH          PIC 9V9(4).
               10  Q2-GROWTH          PIC 9V9(4).
       
       01  CALCULATION-FIELDS.
           05  COMPUTATION-AREA.
               10  LOAN-TERM-MONTHS   PIC 9(3)       VALUE ZERO.
               10  MONTHLY-RATE       PIC 9(1)V9(8)  VALUE ZERO.
           05  COMPUTATION-AREA-ALT REDEFINES COMPUTATION-AREA.
               10  BINARY-MONTHS      PIC 9(4) COMP.
               10  FILLER             PIC X(5).
           
           05  FINANCIAL-WORK-AREA.
               10  DEPRECIATION-VALUE PIC 9(7)V99    VALUE ZERO.
               10  TEMP-RESULT        PIC 9(9)V9(6)  VALUE ZERO.
               10  POWER-RESULT       PIC 9(9)V9(6)  VALUE ZERO.
           05  FINANCIAL-WORK-AREA-ALT REDEFINES FINANCIAL-WORK-AREA.
               10  PACKED-RESULT      PIC 9(15) COMP-3.
               10  FILLER             PIC X(8).
           
           05  BUSINESS-WORK-AREA.
               10  EXPENSES-AMOUNT    PIC 9(8)V99    VALUE ZERO.
               10  NET-PROFIT         PIC S9(8)V99   VALUE ZERO.
               10  FUTURE-REVENUE     PIC 9(9)V99    VALUE ZERO.
           05  BUSINESS-NUMERIC REDEFINES BUSINESS-WORK-AREA.
               10  NUMERIC-VALUES     PIC 9(9)V99 OCCURS 3 TIMES.
           
       01  MULTI-FORMAT-RESULTS.
           05  RESULT-AREA.
               10  NUMERIC-RESULT     PIC S9(9)V9(4) VALUE ZERO.
               10  INTEGER-PORTION    PIC 9(9).
               10  DECIMAL-PORTION    PIC V9(4).
           05  DISPLAY-FORMATS REDEFINES RESULT-AREA.
               10  MORTGAGE-PAYMENT   PIC +$$,$$9(9).9(4).
               10  FILLER             PIC X(4).
       
       01  ASSET-RESULTS.
           05  ASSET-NUMERIC-RESULT   PIC S9(9)V9(4) VALUE ZERO.
           05  ASSET-NET-VALUE REDEFINES ASSET-NUMERIC-RESULT
                                      PIC +$$,$$9(9).9(4).
       
       01  PROFIT-RESULTS.
           05  PROFIT-NUMERIC-RESULT  PIC S9(9)V9(4) VALUE ZERO.
           05  PROJECTED-PROFIT REDEFINES PROFIT-NUMERIC-RESULT
                                      PIC +$$,$$9(9).9(4).
       
       PROCEDURE DIVISION.
       MAIN-LOGIC.
           
           *> Initialize tax brackets for complex tax calculation
           MOVE 10.0000 TO BRACKET-RATE (1)
           MOVE 22.5000 TO BRACKET-RATE (2)
           MOVE 37.0000 TO BRACKET-RATE (3)
           
           *> Set location modifier for special tax handling
           MOVE -05.2500 TO LOCATION-MODIFIER
           MOVE "Y" TO TIERED-FLAG
           MOVE "TX" TO SPECIAL-HANDLING
           
           *> Example 1: Complex Mortgage Payment with Redefined Fields
           *> Uses both regular fields and their redefined alternatives
           COMPUTE BINARY-MONTHS = LOAN-TERM-YEARS * 12
           MOVE BINARY-MONTHS TO LOAN-TERM-MONTHS
           
           *> Extract rate components for custom calculation
           MOVE INTEREST-RATE TO RATE-COMPONENTS
           DISPLAY "DEPRECIATION-RATE: "
                                     INTEREST-RATE UPON SYSOUT

           DISPLAY "DEPRECIATION-RATE: "
                                     INTEREST-RATE UPON SYSOUT
           DISPLAY "WHOLE-PART: "
                                     WHOLE-PART UPON SYSOUT
           DISPLAY "DECIMAL-PART: "
                                     DECIMAL-PART UPON SYSOUT

           COMPUTE MONTHLY-RATE =
               (WHOLE-PART + (DECIMAL-PART / 10000)) / 100 / 12
           
           *> Calculate power result using redefined structures
           COMPUTE PACKED-RESULT = 
               (1 + MONTHLY-RATE) ** LOAN-TERM-MONTHS
           MOVE PACKED-RESULT TO POWER-RESULT
           
           *> Final mortgage calculation with the formatted display result
           COMPUTE NUMERIC-RESULT ROUNDED =
               PRINCIPAL-AMT * 
               (MONTHLY-RATE * POWER-RESULT) / 
               (POWER-RESULT - 1)



           *> Move the numeric result to the edited display field
           MOVE NUMERIC-RESULT TO MORTGAGE-PAYMENT
           
           DISPLAY "Monthly Mortgage Payment: " MORTGAGE-PAYMENT 
               UPON SYSOUT
           
           *> Example 2: Asset Valuation with Complex Tax Structure
           *> Uses the redefined tax data structure for calculation
           
           *> First convert rate data to the combined numeric format
           COMPUTE COMBINED-RATE-VAL =
               DEPRECIATION-RATE * 100000 + DEPRECIATION-YEARS
           MOVE "A" TO RATE-CATEGORY
           DISPLAY "After line 133 - DEPRECIATION-RATE: "
               DEPRECIATION-RATE UPON SYSOUT
           DISPLAY "After line 133 - COMBINED-RATE-VAL: "
               COMBINED-RATE-VAL UPON SYSOUT

           *> Calculate depreciation based on category
           DISPLAY "Before line 143 - DEPRECIATION-RATE: "
               DEPRECIATION-RATE UPON SYSOUT
           COMPUTE POWER-RESULT = DEPRECIATION-RATE / 100
           DISPLAY "Before line 143 - DEPRECIATION-RATE / 100 = "
               POWER-RESULT UPON SYSOUT
           DISPLAY "Before line 143 - ASSET-VALUE = "
               ASSET-VALUE UPON SYSOUT
           IF RATE-CATEGORY = "A"
               COMPUTE POWER-RESULT = ASSET-VALUE * POWER-RESULT
               DISPLAY "ASSET-VALUE * (DEPRECIATION-RATE / 100) = "
                   POWER-RESULT UPON SYSOUT
               DISPLAY "DEPRECIATION-VALUE BEFORE = "
                   DEPRECIATION-VALUE UPON SYSOUT
               COMPUTE DEPRECIATION-VALUE =
                   ASSET-VALUE * (DEPRECIATION-RATE / 100)
               DISPLAY "DEPRECIATION-VALUE AFTER COMPUTE = "
                   DEPRECIATION-VALUE UPON SYSOUT
               MOVE POWER-RESULT TO DEPRECIATION-VALUE
               DISPLAY "DEPRECIATION-VALUE AFTER MOVE = "
                   DEPRECIATION-VALUE UPON SYSOUT
           ELSE
               COMPUTE DEPRECIATION-VALUE = 
                   ASSET-VALUE * (DEPRECIATION-RATE / 100) * 0.85
           END-IF
           
           *> Complex asset calculation with tiered tax and location modifiers
           EVALUATE TRUE
               WHEN TIERED-FLAG = "Y"
                   IF ASSET-VALUE > 1000000
                       COMPUTE TEMP-RESULT =
                           (DEPRECIATION-VALUE *
                           (BRACKET-RATE(3) / 100))
                       COMPUTE ASSET-NUMERIC-RESULT ROUNDED =
                           ASSET-VALUE - DEPRECIATION-VALUE +
                           TEMP-RESULT -
                           (ASSET-VALUE * 0.0075 * 
                           FUNCTION SQRT(ASSET-VALUE / 100000))
                       IF SPECIAL-HANDLING = "TX"
                           COMPUTE ASSET-NUMERIC-RESULT = 
                               ASSET-NUMERIC-RESULT + LOCATION-MODIFIER
                       END-IF
                   ELSE
                       COMPUTE TEMP-RESULT =
                           (DEPRECIATION-VALUE *
                           (BRACKET-RATE(1) / 100))
                       COMPUTE ASSET-NUMERIC-RESULT ROUNDED =
                           ASSET-VALUE - DEPRECIATION-VALUE +
                           TEMP-RESULT -
                           (ASSET-VALUE * 0.0075 * 
                           FUNCTION SQRT(ASSET-VALUE / 100000))
                   END-IF
               WHEN OTHER
                   COMPUTE ASSET-NUMERIC-RESULT ROUNDED =
                       ASSET-VALUE - DEPRECIATION-VALUE +
                       (DEPRECIATION-VALUE * (FLAT-TAX-RATE / 100)) -
                       (ASSET-VALUE * 0.0075)
           END-EVALUATE
           
           *> Move the numeric result to the edited display field
           MOVE ASSET-NUMERIC-RESULT TO ASSET-NET-VALUE
           
           DISPLAY "Asset Net Value After Depreciation: "
               ASSET-NET-VALUE UPON SYSOUT
           
           *> Example 3: Projected Profit with Quarterly Growth Analysis
           *> Use the quarter breakdown structure for detailed calculation
           
           *> Store quarterly growth rates and calculated values in array
           MOVE 07.5000 TO Q1-GROWTH
           MOVE 08.7500 TO Q2-GROWTH
           DISPLAY "After Q1/Q2 write - GROWTH-RATE: "
               GROWTH-RATE UPON SYSOUT
           DISPLAY "After Q1/Q2 write - Q1-GROWTH: "
               Q1-GROWTH UPON SYSOUT
           DISPLAY "After Q1/Q2 write - Q2-GROWTH: "
               Q2-GROWTH UPON SYSOUT

           *> Calculate expenses using array syntax of the redefined field
           COMPUTE NUMERIC-VALUES(1) = 
               ANNUAL-REVENUE * (EXPENSES-RATIO / 100)
           
           *> Calculate net profit
           COMPUTE NUMERIC-VALUES(2) = 
               ANNUAL-REVENUE - NUMERIC-VALUES(1)
           
           *> Calculate future revenue with quarterly compounding
           COMPUTE TEMP-RESULT =
               (1 + (Q1-GROWTH / 100)) * (1 + (Q2-GROWTH / 100))
           COMPUTE NUMERIC-VALUES(3) =
               ANNUAL-REVENUE * TEMP-RESULT *
               (1 + (GROWTH-RATE / 100)) ** 3
           
           *> Move the calculated values back to named fields
           MOVE NUMERIC-VALUES(1) TO EXPENSES-AMOUNT
           MOVE NUMERIC-VALUES(2) TO NET-PROFIT
           MOVE NUMERIC-VALUES(3) TO FUTURE-REVENUE
           
           *> Final complex profit projection calculation
           COMPUTE TEMP-RESULT =
               FUTURE-REVENUE - (FUTURE-REVENUE *
                   (EXPENSES-RATIO / 100))
           DISPLAY "Before line 222 - DEPRECIATION-RATE: "
               DEPRECIATION-RATE UPON SYSOUT
           DISPLAY "Before line 222 - INTEREST-RATE: "
               INTEREST-RATE UPON SYSOUT
           DISPLAY "Before line 222 - BRACKET-RATE(2): "
               BRACKET-RATE(2) UPON SYSOUT
           DISPLAY "Before line 222 - TEMP-RESULT: "
               TEMP-RESULT UPON SYSOUT

           *> Calculate intermediate steps for debugging
           COMPUTE POWER-RESULT = BRACKET-RATE(2) / 100
           DISPLAY "Step 1: BRACKET-RATE(2) / 100 = "
               POWER-RESULT UPON SYSOUT

           COMPUTE POWER-RESULT = 1 - (BRACKET-RATE(2) / 100)
           DISPLAY "Step 2: 1 - (BRACKET-RATE(2) / 100) = "
               POWER-RESULT UPON SYSOUT

           COMPUTE DEPRECIATION-VALUE = TEMP-RESULT *
               (1 - (BRACKET-RATE(2) / 100))
           DISPLAY "Step 3: TEMP-RESULT * [Step 2] = "
               DEPRECIATION-VALUE UPON SYSOUT

           COMPUTE POWER-RESULT = INTEREST-RATE / 100
           DISPLAY "Step 4: INTEREST-RATE / 100 = "
               POWER-RESULT UPON SYSOUT

           COMPUTE POWER-RESULT = 1 + (INTEREST-RATE / 100)
           DISPLAY "Step 5: 1 + (INTEREST-RATE / 100) = "
               POWER-RESULT UPON SYSOUT

           COMPUTE MONTHLY-RATE = DEPRECIATION-RATE / 200
           DISPLAY "Step 6: DEPRECIATION-RATE / 200 = "
               MONTHLY-RATE UPON SYSOUT

           COMPUTE MONTHLY-RATE = 1 + (INTEREST-RATE / 100) -
               (DEPRECIATION-RATE / 200)
           DISPLAY "Step 7: [Step 5] - [Step 6] = "
               MONTHLY-RATE UPON SYSOUT

           COMPUTE DEPRECIATION-VALUE = DEPRECIATION-VALUE *MONTHLY-RATE
           DISPLAY "Step 8: [Step 3] * [Step 7] = "
               DEPRECIATION-VALUE UPON SYSOUT

           COMPUTE DEPRECIATION-VALUE = DEPRECIATION-VALUE * 0.9875
           DISPLAY "Step 9: [Step 8] * 0.9875 = "
               DEPRECIATION-VALUE UPON SYSOUT

           COMPUTE PROFIT-NUMERIC-RESULT ROUNDED =
               TEMP-RESULT *
               (1 - (BRACKET-RATE(2) / 100)) *
               (1 + (INTEREST-RATE / 100) -
               (DEPRECIATION-RATE / 200)) *
               0.9875

           DISPLAY "Step 10 (ROUNDED): PROFIT-NUMERIC-RESULT = "
               PROFIT-NUMERIC-RESULT UPON SYSOUT
           
           *> Move the numeric result to the edited display field
           MOVE PROFIT-NUMERIC-RESULT TO PROJECTED-PROFIT
           
           *> Display result in the edited format
           DISPLAY "Projected 5-Year Net Profit: " PROJECTED-PROFIT
               UPON SYSOUT
           
           STOP RUN.
