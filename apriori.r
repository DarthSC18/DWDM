data =list(c('Bread','Milk','Butter'),c('Bread','Jam','Honey'))
library(arules)
#converting transaction table
trans_data=as(data,'transactions')
#to view 
inspect(trans_data)
itemFrequencyPlot(trans_data,type='absolute')
#implement apriori
rules=apriori(trans_data, parameter=c(support=0.25,confidence=.90))
sorted_rules=sort(rules,by='lift')
#to view rules
inspect(sorted_rules)
#laoding groceries data set
data("Groceries")
