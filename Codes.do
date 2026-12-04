#UNIVIARATE ANALYSIS
***Urban/Rural Locality***
tab urbrur[pw=weight], format(%15.01gc)
tab distcode
tab region

***Recode Age into Age_group***
drop Age_group
recode p02(15/19=1 "15-19years") (20/24=2 "20-24years") (25/29=3 "25-29years") (30/35=4 "30-35years"),gen(Age_group)
tab Age_group

***Tabulation for sex***
tab a11d

***Rename a11d to sex
rename a11d Sex

***Tabulation for Housing and Tenancy arrangement
tab h05

*** Rename h05 into Housing and Tenancy arrangement
rename h05 Housing_arrangements

***Recode Highest level of Education into Educational_Level***
drop Eduactional_level

drop Educational_level
replace p12b=0 if p12a==1
fre p12b
recode p12b (0 1=5 "No education") (2/4=4 "Basic") (6/8=3 "Secondary") ///
(9 10=2 "Post Secondary") (11/16=1 "Tertiary"),gen(Educational_level)
tab Educational_level

***Recode Read and Write into Literacy_Level)
drop Literacy_Level
recode p11bn(1=1 "Literate") (0=2 "Non-Literate"),gen(Literacy_Level)
tab Literacy_Level

***recode own a functional ICT item into own and not own***
drop ICT_Ownership
gen ICT_Ownership=1 if (p19aa==1|p19ab==1|p19ac==1|p19ad==1) & (inlist(restype,1,2)|inrange(restype,4,16)) & inrange(p02,6,150)
replace ICT_Ownership=0 if ICT_Ownership==. & (inlist(restype,1,2)) & inrange(p02,6,150)
lab de ICT_Ownership 2"NOT_OWN" 1"OWN", modify
lab val ICT_Ownership ICT_Ownership
tab ICT_Ownership,m

**** Recoding from ICT Device to Internet Accessible Device
recode ICT_Ownership (0=2 "NOT_OWN") (1=1 "OWN"), gen(Internet_Access)
tab Internet_Access 

***Recode Socio-economic status based on Tenancy Arrangement***
drop SE_Status
recode h05(1=1 "High") (2=2 "Medium") (3/7=3 "Low "),gen(SE_Status)
tab SE_Status


#BIVARIATE ANALYSIS(Pearson chi-square)
tab urbrur Econ_Status, row chi V
tabulate urbrur [aweight=weight]
tab region Econ_Status, row chi V [pw=weight], format(%15.01gc)
tab Age_group Econ_Status, row chi V 
tab a11d Econ_Status, row chi V 
tab Educational_level Econ_Status, row chi V 
tab Literacy_Level Econ_Status, row chi V
tab ICT_Ownership Econ_Status, row chi V
tab h05 Econ_Status, row chi V

***Recode econact into Economin activity status***
drop Econ_Status
recode econact(2=1 "Unemployed") (1=0 "Employed"),gen(Econ_Status)
drop if Econ_Status == 3


##Linear Logistic Regressions & odds ratio
logit Econ_Status i.Educational_level i.urbrur [pw=weight]
logit, or

logit, or
logit Econ_Status ib1.ICT_Ownership i.Literacy_Level i.urbrur [pw=weight]
logit, or 
logit Econ_Status i.SE_Status i.urbrur [pw=weight]
logit, or

***Recode of regions for Multivariate***
recode region(13=1 "Savannah") (1=2 "Western") (2=3 "Central") (3=4 "Greater Accra")////
(4=5 "Volta") (5=6 "Eastern") (6=7 "Ashanti") (7=8 "Western North") (8=9 "Ahafo")////
(9=10 "Bono") (10=11 "Bono East") (11=12 "Oti")(12=13 "Northern") (14=14 "North East")////
(15=15 "Upper East") (16=16 "Upper West"), gen(REGION)
drop REGION

******* Reportin the odd ratios
logistic Econ_Status i.urbrur i.Educational_level i.Literacy_Level i.Housing_arrangements i.Internet_Access i.Sex  ////
 i.REGION[pw=weight],format(%15.01gc)
*URBAN lOCALITY
logistic Econ_Status i.Educational_level i.Literacy_Level i.Internet_Access i. Housing_arrangements i.Sex if urbrur==1 [pw=weight] 
*RURAL lOCALITY
logistic Econ_Status i.Educational_level i.Literacy_Level i.Internet_Access i.Sex if urbrur==2 [pw=weight] 




table region Educational_level unemployed[pw=weight], format(%15.01gc)

