SELECT *
FROM protfolio.dbo.sheet;


SELECT UpdateSaleDate , CONVERT(Date,SaleDate)
FROM protfolio.dbo.sheet;

UPDATE sheet
SET SaleDate =CONVERT(DATE,SaleDate);

ALTER TABLE sheet
ADD UpdateSaleDate Date;
UPDATE sheet
SET UpdateSaleDate=CONVERT(Date,SaleDate);

SELECT vue.propertyaddress,vue.ParceliD,due.propertyaddress,vue.ParcelID,ISNULL(due.propertyaddress,vue.propertyaddress)
FROM protfolio.dbo.sheet vue
JOIN protfolio.dbo.sheet due
ON vue.ParcelID=due.ParcelID
AND vue.UniqueID <>due.UniqueID
WHERE due.propertyaddress is null

SELECT propertyaddress
FROM protfolio.dbo.sheet;

SELECT 
SUBSTRING (propertyaddress,1,charIndex(',',propertyaddress)-1) AS Firstaddress,
SUBSTRING (propertyaddress,charIndex(',',propertyaddress,+1),LEN(propertyaddress)) AS secondaddress
FROM protfolio.dbo.sheet;

ALTER TABLE sheet
ADD Firstaddress nvarchar(255);
UPDATE sheet
set Firstaddress=SUBSTRING(propertyaddress,1,charindex(',',propertyaddress)-1);
ALTER TABLE sheet
ADD SecondAddress nvarchar(255)
UPDATE sheet
SET SecondAddress=SUBSTRING(propertyaddress,charindex(',',propertyaddress,+1),LEN(propertyaddress))

SELECT OwnerAddress
from sheet

SELECT
PARSENAME(REPLACE(OwnerAddress,',','.'),1),
PARSENAME(REPLACE(OwnerAddress,',','.'),2),
PARSENAME(REPLACE(OwnerAddress,',','.'),3)

FROM protfolio.dbo.sheet;

ALTER TABLE sheet
ADD Firstownername nvarchar(255)
UPDATE sheet
SET Firstownername=PARSENAME(REPLACE(OwnerAddress,',','.'),1)
ALTER TABLE sheet
ADD Secondownername nvarchar(255)
UPDATE sheet
SET Secondownername=PARSENAME(REPLACE(OwnerAddress,',','.'),2)
ALTER TABLE sheet
ADD thirdownername nvarchar(255)
UPDATE sheet
SET thirdownername=PARSENAME(REPLACE(OwnerAddress,',','.'),3)

SELECT *
FROM sheet


SELECT SoldAsVacant,COUNT(SoldAsVacant)
FROM SHEET
GROUP BY SoldAsVacant
Order By 2

SELECT SoldAsVacant,COUNT(*) OVER (PARTITION BY SoldAsVacant)
FROM Sheet

SELECT SoldAsVacant,
CASE
WHEN SoldAsVacant='Y' THEN 'YES'
WHEN SoldAsVacant='N' THEN 'NO'
ELSE SoldAsVacant
END
FROM sheet


UPDATE sheet
SET SoldAsVacant=CASE
WHEN SoldAsVacant='Y' THEN 'YES'
WHEN SoldAsVacant='N' THEN 'NO'
ELSE SoldAsVacant
END
FROM sheet


WITH Rownumcte AS(
SELECT *,
 ROW_NUMBER() OVER (PARTITION BY
    parcelId,
	propertyaddress,
	saleprice,
	saledate,
	legalreference
	ORDER BY
	UniqueID
	) row_num
From sheet
)
SELECT row_num
from sheet
where row_num > 1

ORDER BY parcelid


select *
from sheet

ALTER TABLE sheet
DROP COLUMN propertyaddress,saleprice


