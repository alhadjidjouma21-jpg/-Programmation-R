iris
class(iris)
View(iris) # q2 (pour afficher le nombre de table de la dataframe iris)
nrow(iris) # q3 pour afficher le nombre de ligne
ncol(iris) # q4 lme nombre de colonne
colnames(iris) # q5 afficher le nom de la colonnne
summary(iris) # q6 afficher la synthèse d'une data frame (median, moy,quartille , etc..)
iris[,c(1,5)] # q7 pour afficher uniquemment les colonnes concernnée , on peut utiliser le numero ou le nom de la colonne
iris$Sepal.Length # uniquement pour iris
iris[c(100,103,105),c(2)] # pour afficher les lignne 100,103,105 de la colonnes 2; separé d'une virgule pour mettre la partie colonnes.
iris[c(100,103,105),] #q8 pour afficher les lignne 100,103,105
iris [c(50:100),] # q9 pour afficher uniquement entre un inetrvalle de colonnes ou lignes avec (:) comme searateur entre les colonnes ou lignes 
mean(iris$Sepal.Length) # q10 pour afficher la moyenne de la ligne ou colonne en utilisant toujours le (iris$ avant)
median(iris$Sepal.Width) # q11 pour afficher la median de la ligne ou colonne en utilisant toujours le (iris$ avant)
sd(iris$Petal.Length) # q12 pour afficher l'écart type  en utilisant toujours le (iris$ avant)
quantile(iris$Petal.Width,probs = seq(from = 0.1,to = 0.9,by = 0.1)) # q13 pour afficher les quantille , avec le probs on fait des precision sur le quartille a afficher .
quantile(iris$Petal.Width) # affiche les 4 quantille
quantile(iris$Petal.Width,probs = seq(from = 0.0,to = 1,by = 0.25)) ## pareil avec des precision differentes pour afficher les quantile
