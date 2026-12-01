````markdown
- TODO: 2026-12-01 14:40

sniping formula changes

lowered regional sales rate to > 0.20 from 0.10
changed max auctions of the item from 25 to 8 or less

# TSM Formulas Backup (`Default` Profile)

## Restore Order

1. Create Custom Price Sources first.
2. Create Operations (Shopping, Sniper, Auctioning, Crafting, Mailing, Vendoring, Warehousing).
3. Set up groups and apply operation overrides on the main parent groups listed below.

---

## Custom Price Sources

```text
tgbuycap
5g
```
````

```text
buycap
10g

```

```text
minprofit
1g

```

```text
trueval
max(min(dbmarket,dbrecent,dbhistorical,dbregionsaleavg),vendorsell/0.95,85%destroy)

```

```text
tgminprofit
10s

```

---

## Shopping Operations

### shop_gear_boe

```text
ifgt(dbregionsalerate,0.10,iflt(dbnumauctions,25,ifgt(0.95*min(trueval,dbminbuyout),minprofit,min(55%trueval,75%dbminbuyout,0.95*min(trueval,dbminbuyout)-minprofit,buycap))))

```

```text
restockQuantity: 0
showAboveMaxPrice: false
restockSources.auctions: true

```

### shop_tradegoods

```text
ifgt(dbregionsalerate,0.25,ifgt(dbregionsoldperday,20,ifgt(0.95*min(trueval,dbminbuyout),tgminprofit,min(75%trueval,85%dbminbuyout,0.95*min(trueval,dbminbuyout)-tgminprofit,tgbuycap))))

```

```text
restockQuantity: 0
showAboveMaxPrice: false
restockSources.auctions: true

```

### shop_general

```text
ifgt(dbregionsalerate,0.10,iflt(dbnumauctions,25,ifgt(0.95*min(trueval,dbminbuyout),minprofit,min(55%trueval,75%dbminbuyout,0.95*min(trueval,dbminbuyout)-minprofit,buycap))))

```

```text
restockQuantity: 0
showAboveMaxPrice: false
restockSources.auctions: true

```

---

## Sniper Operations

### simple

```text
check(dbminbuyout,ifgt(dbregionsalerate,0.10,ifgt(0.95*min(trueval,dbminbuyout),minprofit,min(75%min(trueval,dbminbuyout),0.95*min(trueval,dbminbuyout)-minprofit,buycap))))

```

### Base Group / BoEs / Misc (unbound in Default)

```text
check(dbminbuyout,ifgt(dbregionsalerate,0.10,iflt(dbnumauctions,25,ifgt(0.95*min(trueval,dbminbuyout),minprofit,min(45%trueval,65%dbminbuyout,0.95*min(trueval,dbminbuyout)-minprofit,buycap)))))

```

### Trade Goods (unbound in Default)

```text
check(dbminbuyout,ifgt(dbregionsalerate,0.25,ifgt(dbregionsoldperday,20,ifgt(0.95*min(trueval,dbminbuyout),tgminprofit,min(65%trueval,75%dbminbuyout,0.95*min(trueval,dbminbuyout)-tgminprofit,tgbuycap)))))

```

---

## Auctioning Operations

### #Default

```text
minPrice:    max(first(120% SmartAvgBuy / 0.95, 85% trueval), 115% VendorSell, 105% Destroy)
When below min: `Dont post`
normalPrice: 120% trueval
maxPrice:    180% trueval
When above max: `Port at maximun price`
aboveMax:    maxPrice
undercut:    0c
cancelRepostThreshold: 1g
bidPercent: 1 | duration: 2 | postCap: 600 | keepQuantity: 0
cancelUndercut: true | cancelRepost: true | ignoreLowDuration: 0 | maxExpires: 0 | priceReset: none

```

---

## Crafting, Mailing, Vendoring & Warehousing

### Crafting: #Default

```text
minProfit: 100g | minRestock: 10 | maxRestock: 20 | craftPriceMethod: "" (global default)
Global Default Craft Price Method: first(dbminbuyout, dbmarket)*0.95
Global Default Mat Cost Method:   min(dbmarket, crafting, vendorbuy, convert(dbmarket))
Global Buyout Alert Source:       min(100000g, 200% dbmarket)

```

### Mailing: #Default

```text
target: Frank Thetåånk | keepQty: 0 | maxQty: 10 | maxQtyEnabled: false | restock: false
restockSources.bank: false | restockSources.guild: false

```

### Vendoring: #Default

```text
enableBuy: true | enableSell: true | sellSoulbound: false | keepQty: 0 | restockQty: 0 | sellAfterExpired: 20
vsMarketValue: dbmarket | vsMaxMarketValue: 0c | vsDestroyValue: destroy | vsMaxDestroyValue: 0c

```

### Warehousing: #Default

```text
stackSize: 0 | moveQuantity: 0 | keepBagQuantity: 0 | keepBankQuantity: 0
restockQuantity: 0 | restockStackSize: 0 | restockKeepBankQuantity: 0

```

---

## Main Parent Groups & Overrides

Root `[""]` sets `Sniper = simple`, `Shopping = shop_gear_boe`, and `Crafting = #Default` as overrides. `simple` is used everywhere Sniper is active.

```text
Parent Group: [""] (Base / Ungrouped)
  Override: Sniper = simple, Shopping = shop_gear_boe, Crafting = #Default

Parent Group: TSM Forever
  Override: Sniper = simple, Auctioning = #Default
  Inherited/Bound: Shopping = shop_gear_boe

Parent Group: TSM Forever`01 Materials
  Override: Sniper = simple, Shopping = shop_tradegoods, Mailing = #Default
  (Subgroups Elementals, Leather Hides Scales, Bars, Herbs, Cloth and Bolts, Stone and Mining Extras, Cooking and Fish, Engineering Parts, Enchanting, Gems and Pearls, Ores also have Sniper = simple override)

Parent Group: TSM Forever`02 Consumables
  Override: Shopping = shop_tradegoods
  (Subgroup Other Consumables`Forever New also has Mailing = #Default override)

Parent Group: TSM Forever`03 Enhancements
  Override: Sniper = simple, Shopping = shop_general

Parent Group: TSM Forever`04 Bags
  Override: Sniper = simple, Shopping = shop_general, Mailing = #Default

Parent Group: TSM Forever`05 Recipes
  Override: Shopping = shop_general, Mailing = #Default

Parent Group: TSM Forever`06 Utility
  Override: Shopping = shop_tradegoods
  (Subgroups Lockboxes, Crates and Writs, Class Reagents, Shirts also have Mailing = #Default override; Ammunition has Shopping = shop_tradegoods override; Reputation and Special Reagents has Sniper = simple override)

Parent Group: TSM Forever`07 Gear
  Override: Shopping = shop_gear_boe, Mailing = #Default

Parent Group: TSM Forever`Xmog & Gear || Looted A-J
  Override: Sniper = simple, Auctioning = #Default, Mailing = #Default

Parent Group: TSM Forever`Xmog & Gear || Looted K-Z
  Override: Sniper = simple, Auctioning = #Default, Mailing = #Default

Parent Group: SELL
  Override: Sniper = simple, Auctioning = #Default, Mailing = #Default

Parent Group: DO NOT SELL
  Override: Sniper = simple (no Auctioning or Mailing)

Parent Group: Ignore
  Override: Sniper = simple, Auctioning = none, Crafting = none

```

```

```
