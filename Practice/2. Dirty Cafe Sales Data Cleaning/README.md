# Data Cleaning Project 2 (with Excel)

For this exercise I am using the [Cafe Sales - Dirty Data for Cleaning Training](https://www.kaggle.com/datasets/ahmedmohamed2003/cafe-sales-dirty-data-for-cleaning-training)

## Initial Data Inspection

> [!Note]
> Using excel duplicate functionality I was able to identify that the dataset didn't contain any duplicate rows.

### `Transaction ID` column:

All the values on this columns were unique, which is a good news because this column represents the id for each order.

By using a `conditional formatting` to mark duplicate cells red, I confirmed that there were no duplicates in this column.

### `Item`:

By using `Filter` is was able to identify the different product types.

The text formatting of the items looks consistent, but there are `(Blanks)` and values such as `ERROR` and `UNKNOWN`.

I will try to find if the specific items have a fixed price, if so i can replace missing values with the correct item type. If not I plan to replace `(Blanks)` and `ERROR` with `UNKNOWN`.

### `Quantity`, `Price Per Unit` and `Total Spent` columns:

I should convert the data types of these column from `general` to `number`

There also seems to be values that are `(Blanks)` and `ERROR`. I will see if I will be able to calculate these values form the other columns.

### `Payment Method` column:

It seems there are 3 types of payment methods:
- `Cash`
- `Credit Card`
- `Digital Wallet`

I will replace `(Blanks)` and `ERROR` values with `UNKNOWN`.

### `Location` column:

It seems there are 2 types of locations:
- `In-store`
- `Takeaway`

I will replace `(Blanks)` and `ERROR` values with `UNKNOWN`.

### `Transaction Date` column:

The date format seems to be consistent across the column (`dd/mm/yyyy`), with `(Blanks)` and `ERROR` values that will be replaced with `UNKNOWN`.

## Standardize missing values

### Inferring the values for the `Item` column

First of all I used this function to label all the missing vales as `UNKNOWN`. This way it would be easier to identify them.

```excel
=IF(OR(B2="", B2="ERROR"), "UNKNOWN", B2)
```

Also did the same thing for the `Price Per Unit` column.

I used a `Pivot Table` to try to find price for each category of items. I placed `Item` as the rows, `Price Per Unit` as the columns and `Price Per Unit` as the values.

|        Item |    1 |  1.5 |    2 |    3 |    4 |    5 | UNKNOWN | Grand Total |
| ----------: | ---: | ---: | ---: | ---: | ---: | ---: | ------: | ----------: |
|        Cake |      |      |      | 1085 |      |      |      54 |        1139 |
|      Coffee |      |      | 1108 |      |      |      |      57 |        1165 |
|      Cookie | 1026 |      |      |      |      |      |      66 |        1092 |
|       Juice |      |      |      | 1110 |      |      |      61 |        1171 |
|       Salad |      |      |      |      |      | 1082 |      66 |        1148 |
|    Sandwich |      |      |      |      | 1082 |      |      49 |        1131 |
|    Smoothie |      |      |      |      | 1036 |      |      60 |        1096 |
|         Tea |      | 1023 |      |      |      |      |      66 |        1089 |
|     UNKNOWN |  117 |  110 |  119 |  234 |  213 |  122 |      54 |         969 |
| Grand Total | 1143 | 1133 | 1227 | 2429 | 2331 | 1204 |     533 |       10000 |

For `Price Per Unit` values like `1`, `1.5`, `2` and `5` we can safely assign a price to the `UNKNOWN` item types. For example under the `1` column we have only a value for `Cookie`, so that the other 117 `UNKNOWN` values are cookies as well.

From this we can derive these prices for each category:

| Item   | Price Per Unit |
| ------ | -------------- |
| Coffee | 2              |
| Cookie | 1              |
| Salad  | 5              |
| Tea    | 1.5            |

Items like `Cake` and `Juice` have a price per unit of `3`. `Sandwich` and `Smoothie` have a price of `4`. I decided to keep the item type of these as `UNKNOWN` because we don't have enough data to safely infer them.

I didn't delete the original `Item` column, but added a new one besides it (`Inferred Item`). This way we can filter the columns to see which rows were inferred.

### Inferring missing numerical values for `Quantity`, `Price Per Unit` and `Total Spent`

First, I converted the numerical values in the `Quantity`, `Price Per Unit`, and `Total Spent` columns to the `Number` data type. I also standardized missing and invalid values, such as `ERROR` and `(Blanks)`, by replacing them with `UNKNOWN`.

This allowed me to identify missing values consistently and attempt to recover them using information from the other columns.

#### Inferring `Price Per Unit` values from `Item` column

We can use the data from pivot table that we generated on top. From that we get these prices per each item type:

|     Item | Price Per Unit |
| -------: | -------------: |
|   Cookie |              1 |
|      Tea |            1.5 |
|   Coffee |              2 |
|     Cake |              3 |
|    Juice |              3 |
| Sandwich |              4 |
| Smoothie |              4 |
|    Salad |              5 |

Using the above table as a look up table i was able to infer the `UNKNOWN` values of `Price Per Unit` base on the `Item`. I used the function below:

```excel
=IF(E2="UNKNOWN",XLOOKUP(C2,item_types_price_per_unit!$K$2:$K$9,item_types_price_per_unit!$L$2:$L$9,"UNKNOWN"),E2)
```
#### Inferring `Quantity` values from `Total Spent` and `Price Per Unit`

I used the formula below to do that:

```excel
=IF(OR(D2="UNKNOWN",D2="ERROR",D2=""),IF(AND(ISNUMBER(G2),ISNUMBER(H2),G2>0),IFERROR(IF(MOD(H2/G2,1)=0,H2/G2,"UNKNOWN"),"UNKNOWN"),"UNKNOWN"),D2)
```

### Inferring `Total Spent` values from `Quantity` and `Price Per Unit`

I used this formula that uses the new inferred values:

```excel
=IF(ISNUMBER(H2),H2,IF(AND(ISNUMBER(E2),ISNUMBER(G2)),E2*G2,"UNKNOWN"))
```

### Inferring `Price Per Unit` from `Total Spent` and `Quantity`

I used the new inferred columns for `Total Spent` and `Quantity` with this formula:

```excel
=IF(AND(ISNUMBER(I2),ISNUMBER(E2),E2>0),I2/E2,"UNKNOWN")
```

### Filling the missing values for `Payment Method`, `Location` and `Transaction Date`

All these 3 columns have values like `ERROR` and `(Blanks)`, which I replaced with `UNKNOWN`.

I used `UNKNOWN` to mark missing data.

## Arithmetic Checks

To validate the inferred numerical values, I checked whether `Inferred Quantity × Inferred Price Per Unit = Inferred Total Spent` for each transaction.

Out of 10,000 transactions, **9,974 passed the arithmetic check**, with no inconsistencies detected. The remaining 26 transactions could not be fully validated because at least one required numerical value was `UNKNOWN`.

I decided to retain these transactions because there was insufficient information to recover the missing values reliably.

```excel
=IF(AND(ISNUMBER(E2),ISNUMBER(G2),ISNUMBER(I2)),IF(ABS(E2*G2-I2)<0.000001,"CORRECT","INCORRECT"),"UNKNOWN")
```

## Why we can't infer some data

Some rows in `Inferred Item` are still `UNKNOWN` because we can't decide if an item that costs `3` is a `Cake` or a `Juice`, or if a item that costs `4` is a `Sandwich` or a `Smoothie`. Also here we include rows that have `Price Per Unit` missing. There are around `480` rows. 

We also can't infer further `23` rows that contain `UNKNOWN` in the `Inferred Quantity` column, because `Inferred Price Per Unit` or `Inferred Total Spent` are `UNKNOWN`.

We have `26` `UNKNOWN` values in the `Inferred Price Per Unit` column, because `Inferred Quantity` or `Inferred Total Spent` are `UNKNOWN`.

At the end we have `23` `UNKNOWN` values in the rows for `Inferred Total Spent`, because `Inferred Quantity` or `Inferred Price Per Unit` is `UNKNOWN`.

## Conclusion

The cleaning process successfully recovered missing item names, quantities, unit prices, and transaction totals using lookup tables and arithmetic relationships. After cleaning, 9,974 transactions had complete numerical information, and all passed the arithmetic consistency check. The remaining unknown values were retained because insufficient information was available to recover them reliably.