# retail-rfm-customer-segmentation

![RFM dashboard](dashboard.png)

**[View the interactive Tableau dashboard](https://public.tableau.com/views/rfm_customer_segmentation/Dashboard1)**

## Introduction

Retail businesses often spread their marketing budget across all customers, even though they don't contribute equally. Some buy often and spend heavily, while others purchase once or gradually stop coming back. This project applies RFM (Recency, Frequency, Monetary) analysis to the Online Retail II dataset, which contains transactions from a UK-based online giftware retailer between December 2009 and December 2011. Using SQL and Tableau, it segments customers by purchasing behaviour to show where marketing spend should go.

## Objectives
- Clean and prepare the transaction data in SQL.
- Score each customer on recency, frequency, and monetary value.
- Segment customers to identify high-value and at-risk groups.
- Build an interactive Tableau dashboard and recommend an action for each segment.

## Business Questions
1. Who are the highest-value customers?
2. How much revenue does each segment contribute?
3. Which valuable customers are at risk of churning?
4. Which segments should get priority in the marketing budget, and what action suits each?

## Method
The data was cleaned in **SQLite** by removing duplicates, rows without a CustomerID, cancellation invoices, non-positive quantities and prices, non-product codes, and two very large orders that were later cancelled. Each of the 5,852 customers was scored from 1 to 5 on recency, frequency and monetary value, then grouped into six segments.

## Findings
- **Champions are 21.8% of customers** but **generate 69% of revenue (£11.60M)**. They buy recently, often and spend heavily, so the business depends on this small group. Losing even some of them could noticeably reduce revenue.
- **At-Risk customers** are **9% of customers and 8.6% of revenue (£1.44M)**. They have high frequency or spending but haven't bought recently, and **about half have been inactive** for over a year.
- **Loyal customers are 12% of customers and 10.9% of revenue**. Their frequent purchases make them good candidates to become Champions.
Potential (877) and Needs Attention (653) customers together contribute 7.4% of revenue. Potential customers bought recently, while Needs Attention customers are starting to drift.
- **Lost customers are 31% of customers but only 4.2% of revenue**, showing that a large customer count doesn't mean high value.
- The **top 20 customers** (just 0.3% of all customers) generate 21.7% of revenue, so losing even a few of them could significantly reduce sales.

## Recommendations (budget priority)
- **Champions, protect:** Offer loyalty perks, early access to new products, and priority service instead of heavy discounts, since they already buy often. Watch for longer gaps between their orders, so the business can act before they slip away.
- **At Risk, win back:** Start with high spenders who stopped buying recently. Send recommendations based on their past purchases, with a limited-time offer. Track how many buy again and whether the revenue covers the cost.
- **Loyal, grow:** Encourage larger orders with product bundles, related items, and rewards for reaching a spending level. This could help move them into the Champions segment.
- **Potential, grow:** Follow up soon after a purchase with relevant suggestions or a small incentive for the next order, to build a regular buying habit.
- **Needs Attention, remind:** Send low-cost reminders featuring popular or seasonal products. Those who respond can receive more targeted offers.
Lost, spend little: Use occasional automated emails, such as during seasonal sales. Avoid costly campaigns unless a customer shows interest again.

## Limitations
The analysis excludes transactions without a CustomerID, meaning some customer activity may not be captured. In addition, apart from the two large orders removed, cancellations are not subtracted from transaction values, which may overstate customer spending. The dataset also covers the period from 2009 to 2011, so the findings may not fully reflect current customer behaviour.


## Conclusion
Overall, the business should prioritize protecting Champions, winning back valuable At Risk customers, and developing Loyal customers to strengthen long-term revenue. Potential customers also offer opportunities for future growth, while Needs Attention customers can be approached through lower-cost campaigns. In contrast, Lost customers should receive the smallest share of the marketing budget because they contribute the least to revenue. This approach allows the business to allocate its budget based on customer value and potential rather than simply the size of each segment.

## Tools
- SQLite: data cleaning, RFM scoring, and segmentation
- Tableau Public: interactive dashboard
