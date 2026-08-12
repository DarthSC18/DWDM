data=read.csv('kmeans2.csv')
exam_data=data[,4:8]
summary(exam_data)

dist_mat=dist(exam_data, method='manhattan')
dist_mat


model=hclust(dist_mat,method='average')
three_clust=cutree(model,3)
ColorDendrogram(model, three_clust, branchlength=5)
three_clust
