## Pet Normalizer

In this activity, you will be utilizing data normalization practices.

### Instructions

* In pgAdmin, create a new database called `pets_db`.

#### First Normal Form (This part is already done for you in pets_cleaned.csv in teh Resources folder)
* Use Excel to get the data in pets.csv in teh Resources folder into first normal form (1NF)

#### Second Normal Form (First sketch the second normal form with pen and paper and only then implement with SQL)
* Using the normalized data in pets_cleaned.csv, create the following tables so the data is in second normal form:

  * a table called `owner` that has the owner data

  * a table called `pet` that has the pet data
  
  * Both tables above must have a unique primary key. 

  * Each pet in the pet table must be linked with an owner in the owner table.

* Using the pets_cleaned.csv file as guide, insert the data into respective tables. (You may hard-code the primary keys in both tables without using a serial sequence)


### Bonus - Third Normal Form (First sketch the third normal form with pen and paper and only then implement with SQL)

* Create a `service` table that displays the different types of services that are offered.

* Drop the `pet` table and recreate it so that takes an `service_id` that will link each pet to a service in the `service` table.

* Write a query to join all three tables and create a table similar to the data in teh pets_cleaned.csv
