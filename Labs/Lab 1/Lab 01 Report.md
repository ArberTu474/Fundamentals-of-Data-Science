# Foundations of Data Science - Lab 01 Excel Student

## Task 1

Inspect the dataset and identify numerical, categorical, date, identifier and target variables.

| Column                  | Type                        |
| ----------------------- | --------------------------- |
| customer_id             | Identifier                  |
| age                     | Numerical (Discrete)        |
| job                     | Categorical (Nominal)       |
| marital                 | Categorical (Nominal)       |
| education               | Categorical (Ordinal)       |
| region                  | Categorical (Nominal)       |
| income                  | Numerical (Continuous)      |
| account_balance         | Numerical (Continuous)      |
| tenure_years            | Numerical (Discrete)        |
| housing_loan            | Categorical (Binary)        |
| personal_loan           | Categorical (Binary)        |
| contact_channel         | Categorical (Nominal)       |
| campaign_contacts       | Numerical (Discrete)        |
| previous_contacts       | Numerical (Discrete)        |
| days_since_last_contact | Numerical (Discrete)        |
| website_visits          | Numerical (Discrete)        |
| mobile_app_sessions     | Numerical (Discrete)        |
| satisfaction_score      | Numerical (Continuous)      |
| last_contact_date       | Date                        |
| annual_spend            | Numerical (Continuous)      |
| subscribed              | Target (Binary Categorical) |
| engagement_index        | Numerical (Discrete)        |
| income_band             | Categorical (Ordinal)       |

## Task 2

Use Sort and Filter to explore customers by region, job and subscription status.

Using the Sort and Filter functionalities in Excel, I explored the customers based on their region, job and subscription status.

### `region`

I identified 4 regions:

- Central
- Coastal
- North
- South

### `job`

I identified 9 different job categories. Management is the most common job category, while entrepreneur is the least common.

### `subscribed`

By filtering the `subscribed` column, I identified that 49 out of 250 customers have subscribed, while the remaining 201 have not.

## Task 3

Calculate mean income, median age, total annual spend and number of subscribers.

I used the formulas below to calculate the results:

```excel
=AVERAGE(CustomerTable[income])
```

```excel
=MEDIAN(CustomerTable[age])
```

```excel
=SUM(CustomerTable[annual_spend])
```

```excel
=COUNTIF(CustomerTable[subscribed],"yes")
```

The results

| Metric             |      Results |
| ------------------ | -----------: |
| Mean income        |    58,002.53 |
| Median age         |           40 |
| Total annual spend | 1,376,676.37 |
| Subscribers (yes)  |           49 |

## Task 4

Create an Engagement Index = website_visits + mobile_app_sessions.

I added a new column called `engagement_index` and used the formula below:

```excel
=[@website_visits]+[@mobile_app_sessions]
```

## Task 5

Create an Income Band using IF: Low (<40,000), Medium (40,000–69,999), High (>=70,000).

I added a new column called `income_band` and used the formula below:

```excel
=IF(@[income]<40000,"Low",IF(@[income]<70000,"Medium","High"))
```

## Task 6

Summarize customer count and average annual spend by region.

I used the following Excel functions to summarize customers
based on their region:

- `COUNTIF` to calculate the number of customers.
- `AVERAGEIF` to calculate the average annual spend.
- `COUNTIFS` to calculate the number of subscribers.

| Region  | Customer Count | Average Annual Spend | Subscribers |
| ------- | -------------- | -------------------- | ----------- |
| Central | 100            | 5620.66              | 16          |
| North   | 53             | 5084.98              | 9           |
| South   | 51             | 5858.32              | 12          |
| Coastal | 46             | 5355.04              | 12          |

## Task 7

Create a chart of subscriber counts by region.

![Subscribers by Region](./subscribers-by-region.png)

## Task 8

Write four evidence-based observations from the analysis.

1. **Customer distribution:** Central has the highest number of
   customers, with 100 out of 250, representing 40% of the
   entire dataset.

2. **Annual spending:** South has the highest average annual
   spend (5,858.32), while North has the lowest (5,084.98).

3. **Subscription rate:** Although Central has the highest
   number of subscribers (16), Coastal has the highest
   subscription rate (26.09%), compared to Central's 16%.
   This shows that having more customers does not necessarily
   result in a higher subscription rate.

4. **Overall subscription performance:** Only 49 out of 250
   customers subscribed, representing an overall subscription
   rate of 19.6%. This indicates that the majority of customers
   (80.4%) did not subscribe, suggesting that there is room
   for improvement in the effectiveness of the campaign.


| Region  | Customers | Subscribers | Subscription Rate |
| ------- | --------- | ----------- | ----------------: |
| Central | 100       | 16          |            16.00% |
| North   | 53        | 9           |            16.98% |
| South   | 51        | 12          |            23.53% |
| Coastal | 46        | 12          |            26.09% |