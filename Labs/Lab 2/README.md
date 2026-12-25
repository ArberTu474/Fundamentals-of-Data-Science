# Lab 2 - Arber Tusha

## 1. Clean Data

### b. Explore the columns.

| Column | Data Type | Description |
| --- | --- | --- |
| state | Categorical (Nominal) | State where the customer lives. |
| age | Numerical (Discrete) | Age of the customer. |
| area_code | Categorical (Nominal) | Telephone area code of the customer. |
| voice_mail_plan | Categorical (Binary) | Whether the customer has a voicemail plan. |
| number_vmail_messages | Numerical (Discrete) | Number of voicemail messages. |
| total_day_minutes | Numerical (Continuous) | Total minutes spent on daytime calls. |
| total_day_calls | Numerical (Discrete) | Total number of daytime calls. |
| total_day_charge | Numerical (Continuous) | Total charges for daytime calls. |
| number_customer_service_calls | Numerical (Discrete) | Number of calls made to customer service. |
| churn | Categorical (Binary) | Whether the customer stopped using the service. |

### e. Identify which columns you think could help explain the potential reasons for customers churning. Please note: there is no right answer. The point of this question is to help you assess the different columns before starting the analysis.

I believe that the `number_customer_service_calls` and `total_day_charge` columns could be the most relevant to understanding customer churn. A high number of customer service calls may indicate dissatisfaction with the service, while high charges may encourage customers to switch to another provider.

The `voice_mail_plan`, `number_vmail_messages`, `total_day_minutes`, and `total_day_calls` columns could help us understand how actively customers use the service.

Additionally, the `age` and `state` columns could help identify whether certain age groups or geographical regions are more likely to churn.

## 2. Churn Rate