use company_2025;

select C.FULL_NAME, 
CA.STREET,
 char_length(CA.STREET) as dlugosc_ulicy ,
 Left ( CA.STREET, 5) as pierwsze_5_liter from CLIENT C 
 join CLIENT_ADDRESS CA on C.CLIENT_ID=CA.CLIENT_ID;
 
 select C.SHORT_NAME, AT.ADDRESS_TYPE_NAME
 from CLIENT C left join  CLIENT_ADDRESS CA on C.CLIENT_ID=CA.CLIENT_ID
 left join ADDRESS_TYPE AT on AT.ADDRESS_TYPE_ID=CA.ADDRESS_ID;
 
 select P.PRODUCT_NAME, C.CATEGORY_NAME,
 left(P.PRODUCT_NAME, 3) as pierwsze_3_znaki 
 from PRODUCT P join  CATEGORY C on C.CATEGORY_ID=P.CATEGORY_ID;


 select distinct P.PRODUCT_NAME, P.DESCRIPTION from PRODUCT P 
 join ORDER_POSITION OP on OP.PRODUCT_ID=P.PPRODUCT_ID;       
 
 
 # 2
 select C.SHORT_NAME,O.ORDER_DATE,O.ORDER_NUMBER ,
 datediff(curdate(),O.ORDER_DATE)  as dni_od_zamowienia
 from CLIENT C 
 join `ORDER` O on O.CLIENT_ID=C.CLIENT_ID;
 
 select O.ORDER_DATE,O.ORDER_NUMBER , O.ORDER_STATUS,
 date_add(O.ORDER_DATE, interval 14 day ) as termin_platnosci
 from `ORDER` O where O.ORDER_STATUS not in ('zwrocone', 'Zamkniete');
 
 select e.FIRST_NAME, e.LAST_NAME, e.DATE_OF_EMPLOYMENT, 
 dayname(e.DATE_OF_EMPLOYMENT) as dzien_tygodnia,
 d.DEPARTMENT_NAME
 from EMPLOYEE e 
 left join DEPARTMENT d on d.DEPARTMENT_ID=e.DEPARTMENT_ID;
 
 select c.CLIENT_ID,c.SHORT_NAME,
 datediff(max(o.ORDER_DATE),min(o.ORDER_DATE)) as roznica_dni
 from CLIENT c 
 left join `ORDER` o on o.CLIENT_ID=c.CLIENT_ID
 group by c.CLIENT_ID,c.SHORT_NAME;
 
 
#3
select c.SHORT_NAME, group_concat(ca.STREET separator ',') 
as lista_adresow
from CLIENT c
left join CLIENT_ADDRESS ca on ca.CLIENT_ID=c.CLIENT_ID
group by c.CLIENT_ID,c.SHORT_NAME;

select distinct concat(CITY, ',' , left(POSTAL_CODE, 2)) as miasto_i_prefix
from CLIENT_ADDRESS
where POSTAL_CODE is not null;

select concat(e.LAST_NAME, ',' , e.FIRST_NAME) as pracownik,
d.DEPARTMENT_NAME,
datediff(curdate(), e.DATE_OF_EMPLOYMENT ) as liczba_dni_od_zatrudnienia
from EMPLOYEE e 
left join DEPARTMENT d on d.DEPARTMENT_ID=e.DEPARTMENT_ID;

select concat(c.FULL_NAME, '-' , c.SHORT_NAME) as klient,
group_concat(right(o.ORDER_NUMBER, 3) separator ',') as ostatnie_cyfry_zamowien
from CLIENT c
left join `ORDER` o on o.CLIENT_ID=c.CLIENT_ID
group by c.CLIENT_ID,c.FULL_NAME,c.SHORT_NAME;

SELECT e.FIRST_NAME, e.LAST_NAME,
   concat( 
lower(left(e.FIRST_NAME, 3)), 
upper(right(e.LAST_NAME, 4)),
    char_length(e.FIRST_NAME)) AS haslo
FROM EMPLOYEE e;

 