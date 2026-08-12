data = read.csv('average_link.csv') #data loading
#convert to distance matrix
dist_mat=as.dist(data)
#loading library
library(cluster)
#applying average link algo
model=hclust(dist_mat,method= 'average')
model
#plotting dendogram
plot(model)
plot(as.dendrogram(model))
#finding three cluster
three_clust=cutree(model,3)
two =cutree(model,2)

library(sparcl)
ColorDendrogram(model, three_clust, branchlength=5)
data=iris[,1:4]
summary(data)
dist_mat=dist(data,method='manhattan')
dist_mat
#applying average link algo
model=hclust(dist_mat,method='average')
three_clust=cutree(model,3)
ColorDendrogram(model, three_clust, branchlength=5)
three_clust
