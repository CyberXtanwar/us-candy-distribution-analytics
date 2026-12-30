import pandas as pd 
df =pd.read_csv(r"D:\Tarun\data practice\project 4 supply chain\US+Candy+Distributor\Candy_Sales.csv")
print(df.info())

### cleaning data -- 
# print(df.isna().sum())      ## no missing values 
# print(df.duplicated().sum())  ## no duplicates 

# print(df["Region"].nunique())
# print(df["Region"].value_counts())


### checking incorrect numerical data ---      no incorrect data found
# print(df[(df["Sales"] <= 0) |
#          (df["Units"] <= 0) |
#          (df["Gross Profit"] <= 0) |
#          (df["Cost"] <= 0)]["Order ID"])

## converting dtype to date 

df["Order Date"]=pd.to_datetime(df["Order Date"], errors="coerce")
df["Ship Date"]=pd.to_datetime(df["Ship Date"], errors="coerce")
# print(df.info())

# print(df["Order Date"].min(), df["Order Date"].max())  #### shiping date is in 2030
# print(df["Ship Date"].min(), df["Ship Date"].max())

df["Shipping Days"] = (df["Ship Date"] - df["Order Date"]).dt.days  ## shipping days are always over 2000 

# print(df["Shipping Days"].describe())
# print((df["Ship Date"] - df["Order Date"]).dt.days.value_counts().sort_index())

df["Ship Date"] = (
    df["Ship Date"] - pd.to_timedelta(2000, unit="D")  
)   #### used to_timedelta to make a time duration 

df["Shipping Days"] = (df["Ship Date"] - df["Order Date"]).dt.days
# print(df["Shipping Days"].describe())

print(df.to_csv(r"D:\Tarun\data practice\project 4 supply chain\candy_sales_cleaned.csv", index=False))

######   cleaning complete -  
## 1 converted date dttype from obj to date
## 2 difference bw ship date and order date was always 2000 or + days 
## 3 subtracted 2000 from shiping days to correct the dates , 