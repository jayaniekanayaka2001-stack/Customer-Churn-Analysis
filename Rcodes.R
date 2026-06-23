library(readxl)
library(dplyr)
library(ggplot2)
library(psych)
library(tidyr)
library(survey)
library(scales)
str(Telco)
summary(Telco)
dim(Telco)
colSums(is.na(Telco))  #Check missing values
Telco$Churn <- as.factor(Telco$Churn)  #Convert categorical variables to factors
Telco$customerID <- NULL #Remove customer ID

##EXPLORATARY DATA ANALYSIS
# 01. Churn Distribution
#Caculate churn rate

table(Telco$Churn)
prop.table(table(Telco$Churn))

ggplot(Telco, aes(Churn)) +
  geom_bar()

ggplot(Telco,aes(gender,fill=Churn))+
  geom_bar(position="fill")

ggplot(Telco,aes(SeniorCitizen,fill=Churn))+
  geom_bar(position="fill")

ggplot(Telco,aes(tenure,fill=Churn))+
  geom_histogram()

ggplot(Telco,aes(Churn,MonthlyCharges))+
  geom_boxplot()
  
## Relationships

chisq.test(table(Telco$Contract,
                 Telco$Churn))

chisq.test(table(Telco$InternetService,
                 Telco$Churn))

chisq.test(table(Telco$PaymentMethod,
                 Telco$Churn))

chisq.test(table(Telco$TechSupport,
                 Telco$Churn))



  
  







