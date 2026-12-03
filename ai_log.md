# &#x20;                 **AI-Assisted Workflow Log**

##### **Prompt Used**

###### &#x20;  **Task**

&#x20;       Draft the Context, Insight and Recommendation sections for a demand-planning decision memo.

###### &#x20;  **Context**

&#x20;       The analysis covers festive demand planning for 20 SKUs using historical sales data, stock-out filtering, category uplifts, stocking-risk 

&#x20;       probabilities and inventory commitments.

&#x20;   **Verified numbers:**

&#x20;       Planned vs committed units:

&#x20;            -> Dry Fruits \& Gifting: 5894 planned vs 6090 committed

&#x20;            ->Pooja \& Decor: 7356 planned vs 7030 committed

&#x20;            ->Snacks \& Beverages: 10116 planned vs 10250 committed

&#x20;            ->Sweets \& Mithai: 10290 planned vs 9800 committed



&#x20;      --> Festive stock-out incidence: 22.5%

&#x20;       

&#x20;      --> Regular stock-out incidence: 6.01%

&#x20;

&#x20;      --> Covered SKUs: 6, 10, 20



&#x20;      --> Top-up needed SKUs: 1, 11, 13, 17, 19



&#x20;      --> Total recommended top-up quantity: approximately 2117 units

&#x20;

&#x20;      --> Hold-back check average forecast gaps:

&#x20;            ->  Dry Fruits \& Gifting: -3.37%

&#x20;            ->  Pooja \& Decor: -2.77%

&#x20;            -> Snacks \& Beverages: -1.15%

&#x20;            ->  Sweets \& Mithai: 2.12%

&#x20;      -->No Focus SKU is marked Review under the shape\_flag test.



###### &#x20;    **Constraints**

&#x20;      

&#x20;    **-**->  Do not invent causes or assumptions not supported by the data.

&#x20;    -->  Explicitly identify the benchmark for every comparison.

&#x20;    -->  Use plain business language.

&#x20;    -->  If the cause of an outcome is not known from the data, state "cause unknown".

&#x20;    -->  Do not recompute any figures.

&#x20;    -->  Keep the memo concise.



###### &#x20;    **Format**



&#x20;          Write Context, Insight and Recommendation sections using complete sentences and quantitative evidence.



&#x20;

##### **Issues Found In First AI Draft**



###### &#x20;   **Problem 1**

&#x20;       

&#x20;         The draft claimed that supplier delays caused stock-outs.



&#x20;         **Why this was incorrect:** The dataset contains no information about supplier performance.



&#x20;         **Prompt fix: Added the instruction:**



&#x20;         "Do not infer causes. When a cause is not supported by the dataset, write 'cause unknown'."



###### &#x20;   **Problem 2**



&#x20;        **T**he draft described inventory gaps as "significant" without stating the comparison basis.



&#x20;        **Why this was incorrect:** The assignment requires that every comparison clearly state its benchmark.



&#x20;        **Prompt fix: Added the instruction:**



&#x20;       "Explicitly state what each quantity is being compared against (for example, committed units versus planned units)."





##### **Validation Note**



###### &#x20;    **Title**

&#x20;       Festive Demand Planning Stocking-Risk Review

###### &#x20;    **Sources**

###### &#x20;    **-** zepto\_festive.db

###### &#x20;    - sku\_plan.csv

###### &#x20;    - focus\_weeks.csv

###### &#x20;    - zepto\_analysis.xlsx

###### &#x20;    - SQL outputs from Parts A and B 

###### &#x20;    **AI Usage**

&#x20;        **AI assistance was used only to draft narrative text for the memo. All calculations, SQL queries, Python validation and spreadsheet outputs were**    

&#x20;      **completed and verified separately.**

&#x20;     

##### **Manual Checks Performed**

&#x20;   -- Verified category planned and committed totals against the Pivot Table.

&#x20;   -- Verified stock-out incidence values against SQL outputs.

&#x20;   -- Verified Focus SKU status classifications.

&#x20;   -- Verified top-up calculations.

&#x20;   -- Verified hold-back check percentages.

&#x20;   -- Verified that no Focus SKU was flagged Review.



##### **Changes Made**

&#x20;

&#x20;   -- Removed unsupported explanations for stock-outs.

&#x20;   -- Replaced vague comparisons with quantified statements.

&#x20;   -- Added explicit benchmarks for all comparisons.

&#x20;   -- Added owner roles and due dates to recommendations.  

##### 

##### **Analysis Limits**



&#x20;   -- Historical stock-outs may understate true demand.

&#x20;   -- Future festive demand may differ from historical uplift patterns.

&#x20;   -- Demand probabilities rely on a normal-distribution assumption.

&#x20;   -- Supplier and logistics constraints are not represented in the dataset.

&#x20;   -- Reasons for stock-outs are not captured; cause unknown    















&#x20;        

&#x20;





