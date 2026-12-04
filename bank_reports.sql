--1.Əmək pensiyasi alan və hal hazirda aktiv krediti olub 
--"GTKR" kodlu məhsulu alan müştərilərin məlumatları ekrana çıxarılır

select * from customer c 
join credit_contract cc on c.cif=cc.cif
where INCOME_TYPE like '%Pension%'
and product_code like '%GTKR%' 
and cc.status like '%ACTIVE%';

--2. 'BRED' ya da 'BBLK' koduna məxsus məhsulu alan , hesab nömrəsində həm "9" həm də "1" olan ,
--eyni zamanda "19" və "91" olmayan müştəri müqavilələrini ekrana çıxarır

select  cc.contract_number, 
        t.account_number 
from credit_contract cc
join transaction t on cc.account_number=t.account_number 
where cc.product_code in ('BRED' , 'BBLK') 
and t.account_number like '%1%' 
and  t.account_number like '%9%' 
and t.account_number not like  '%19%'
and t.account_number not like  '%91%';

--3.Hər bir şəhər və ya bölgə üçün, 'BRED' və ya 'BBLK' məhsul koduna sahib 
--kredit müqaviləsi olan müştərilərin POS (satış nöqtəsi) əməliyyatlarının sayını  ekrana çıxarır.
select  c.REGISTERED_CITY_REGION,count(*)
from customer c
join credit_contract cc on  c.cif=cc.cif
join transaction t on cc.account_number=t.account_number 
where cc.product_code in ('BRED' , 'BBLK') and t.TRANSACTION_TYPE
like '%POS%'
group by c.REGISTERED_CITY_REGION;

--4.Müştərinin açdığı ilk kredit müqaviləsinin tarixini,
--həmin tarixə uyğun olan müqavilə nömrəsini və müştərin CİF-sini ekrana çıxarır.

select * 
from (
select 
      open_date,
      cif,
      contract_number,
      dense_rank() over (partition by cif order by open_date) as first_credit
from credit_contract ) 
where first_credit=1;

        
--5. Hər bir gəlir növü üzrə ən böyük 3 əməliyyat məbləği olan müştəriləri seçir 
--və onların CIF, gəlir növü və ümumi əməliyyat məbləğini göstərir.
select * from (
select cif,
       income_type ,
       total_amnt,
dense_rank() over(partition by income_type order by  total_amnt desc) as amnt
from(
select c.cif,
      c.income_type ,
      sum(t.amount) as total_amnt from customer c 
join credit_contract cc on c.cif=cc.cif join
      transaction t 
      on
 cc.account_number= t.account_number 
 group by c.cif,
          c.income_type 
      )a
      )b
where amnt<=3;

--6.Hər bir müştərinin  CİF kodunu və aylıq gəlirini əks etdirən sorğu yazın.

select  cif,
case 
  when average_pension>0 then average_pension
  when average_salary>0 then average_salary
  else 0
  end as income
from customer;


--7.Hər bir məhsul üzrə müştərinin ortalama ömrünün neçə ay oldğunu hesablayın.

select cc.product_code,
       round(avg(months_between(sysdate,c.birth_date))) as orta_yash
from customer c
join credit_contract cc on c.cif=cc.cif
group by cc.product_code ; 

--8.Ən azı 2 məhsulu olan aktiv müştərilərin bölgələr üzrə sayını əks etdirən sorğu yazın.
select c.REGISTERED_CITY_REGION,
       count(*)
from customer c 
join credit_contract cc on c.cif=cc.cif
where lower(cc.status) like '%active%'
group by c.REGISTERED_CITY_REGION
having count(cc.product_code)>=2;



--9.Hər bir müştəri üzrə sonuncu tranzaksiya növü və məbləğini əks etdirən sorğu yazın.

select * from (
select cc.cif,
       t.t_date,
       t.amount,
       row_number() over(partition by cc.cif order by t.t_date desc) as num
from credit_contract cc join transaction t on cc.account_number=t.account_number)
where num=1;

--10.Bugünə qədər ən azı bir əməliyyat edən lakin heç bir taksit 
--əməliyyatı etməyən Birkart müştəriləri hansılardır?
select * from(
   select cif ,
          product_name,
          transaction_type,
          row_number() over (partition by cif order by amount) as num
from(
        select cc.cif,
               p.product_name,
               t.transaction_type,
               t.amount from transaction t  
        join credit_contract cc on t.account_number=cc.account_number 
        join product p on p.product_code=cc.product_code
        where t.transaction_type not like '%Taksit%'
        and upper(p.product_name) like '%VISA RED%')y
)x
where num>=1;

