# Data Cleaning Project (with Excel)

## Identify data quality problems

> [!Note]
> The dataset didn't have any duplicates
- `first_name`: has `(Blank)` values
- `last_name`: has `(Blank)` values
- `email`: has values that are not valid like (`@example.org`). Also the column is duplicated
- `employer`: has values that are not in the same format
- `ipv4_address`: has `(Blank)` values
- `$transaction_total`: is of type `currency`, which we might want to change

## Changes that I did in the data

### Duplicate `email` columns 

There are 2 columns for `email`. To make sure that these columns contain the same data, I inserted a new column with this function that return `TRUE` or `FALSE`:

```excel
=COL_A=COL_B
```
Using `filter` in the new created feature I saw that the value `TRUE` was the only value in that column, so this means that the `email` columns are the same. Based on this I deleted one of the columns.

### Columns with `(Blank)` values

Columns that had banks were:
- `first_name`
- `last_name`
- `ipv4_address`

I used the function below, on a new column, to add a replacement value of `Unknown`:

```excel
=IF(A2="","Unknown",A2)
```

I copied the new values and used `paste as value` on the old columns.

I decided to replace missing first names, last names and IP addresses with `Unknown` to clearly indicate that the information is unavailable, without inventing potentially incorrect data.

### Inconsistent text

`employer` column has text in lower case all uppercase etc., so I decided to use the function below on a new column to trim white spaces and use the `proper` formatting.

```excel
=PROPER(TRIM(COL_A))
```

### Mixed data types

The `password` columns contained `number` and `text` values. This could be seen by the cell alignment. `text` to the right and `number` to the left, but to be sure I used the below formula in a new column:

```excel
=IF(ISTEXT(F2),"Text", "Not text")
```

Then I used the formula below to convert these `number` values to `text` values:

```excel
=IF(ISTEXT(F2), F2, F2&"")
```

### Marking invalid email formats

The `email` column has invalid values like `@example.org`. With the function below I can identify those values:

```excel
=IFERROR(IF(AND(LEN(C2)>0,SEARCH("@",C2)>1,LEN(C2)-LEN(SUBSTITUTE(C2,"@",""))=1,SEARCH(".",C2,SEARCH("@",C2)+2)>SEARCH("@",C2)+1,RIGHT(C2,1)<>".",ISERROR(SEARCH(" ",C2))),"Valid","Invalid"),"Invalid")
```

> [!Note]
> I used an AI agent to generate this formula

### Finding and dealing with outliers 

This is the data that I calculated from the `$transaction_total` column:

|   min |           max |     average |  median |      Q1 |     Q3 |
| ----: | ------------: | ----------: | ------: | ------: | -----: |
| $1.31 | $8,522,382.50 | $115,608.89 | $794.68 | 362.825 | 1436.8 |

Also by plotting a quick scatter plot we can get the confirmation that we might have some outliers.

![scatter plot](/assets/image2.png)

The average (`$115,608.89`) is significantly higher than the median (`$794.68`), indicating a strongly right-skewed distribution.

The outliers should be investigated before removing them. I added a new column to the right of `$transaction_total`, which marks which row can be a potential outlier.

Potential outliers were decided using **IQR**.

$`IQR = Q3 -Q1`$

$`IQR = 1073.98`$

The boundaries are specified using the standard $`1.5 × IQR`$ rule.
- The lower boundary

$`Lower = Q1 - 1.5 × IQR`$

$`Upper = Q3 + 1.5 × IQR`$

$`Lower = -1248.14`$

$`Upper = 3047.76`$

I Added a new column that marks the values outside of `-1248.14` and `3047.76` as outliers. I used the function below:

```excel
=IF(OR(M2<-1248.14,M2>3047.76),"Potential Outlier","Normal")
```

Using this other function I was able to count `69` potential outliers:

```excel
=COUNTIF(N2:N604, "Potential Outlier")
```

I decided to keep the rows containing potential outliers because these values might represent legitimate transactions. Removing them without further investigation could result in the loss of valuable data.

If these values are suspected to be incorrect, I would contact the company responsible for the dataset to verify them and request corrections if necessary.

## Checking the data 

### Validating the `datetime` column

I used the formula below to make sure that i didn't have any numbers:

```excel
=ISNUMBER(J2)
```

And I got only `FALSE` values.

Also looking at the filter for the `datetime` column I got only these values, that looked good:

![datetime column filter](/assets/image.png)
