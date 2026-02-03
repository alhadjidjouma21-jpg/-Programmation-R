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

# Exercice 2
# Q1 -Importer les données directement depuis GitHub
dfManga <- read.csv("https://raw.githubusercontent.com/asardell/IUT_SD1/main/dataset/manga.csv", 
                    header = TRUE, sep = ",", dec = ".")

dfAnime <- read.csv("https://raw.githubusercontent.com/asardell/IUT_SD1/main/dataset/anime.csv", 
                    header = TRUE, sep = ",", dec = ".")

# Vérifier la classe
class(dfManga)
class(dfAnime)
# Q2
View(dfAnime)
View(dfManga)
# Q3
dim(dfAnime)
dim(dfManga)
# Q4
mean(dfAnime$Score)# qui est la moyenne la plus élévée
mean(dfManga$Score) 
# Q5
sum(dfAnime$Vote) # qui a le plus de vote
sum(dfManga$Vote)
#Q6
sd(dfAnime$Score)
sd(dfManga$Score) # le plus homogène
#Q7
quantile(dfAnime$Score,probs = seq(from = 0.1,to = 0.9, by = 0.1)) # C'est le decile 1 le plus petit
quantile(dfManga$Score,probs = seq(from = 0.1,to = 0.9, by = 0.1))

#Les fonctions subset(), table() et prop.table()
# Q1 
extraction1 <- subset(dfManga, Score > 9)
nrow(extraction1) # LE RESULTAT CEST 10
head(dfManga) 
#q2
extraction2 <- subset(dfManga, Vote >= 200000)
nrow(extraction2) # LE RESULTAT CEST 12
#Q3
extraction3 <- subset(dfManga, Vote >= 200000 & Score >= 8)
nrow(extraction3)# LE RESULTAT CEST 11
# q4
extraction4 <- subset(dfManga, Score >= 7 & Score <= 8)
nrow(extraction4)# LE RESULTAT CEST 8038
#Filtre sur les Animes
#Q1
effectifRating <- table(dfAnime$Rating)
print(effectifRating)
length(effectifRating)
prop.table(effectifRating)
# Q2
extraction2 <- subset(dfAnime, Rating == "R - 17+ (violence & profanity)")
nrow(extraction2) # le Resultat c'est 1538
#Q3
extraction3 <- subset(dfAnime, Rating == "R - 17+ (violence & profanity)" &
                        Score >= 8)
nrow(extraction3) # le Resultat c'est 328
#Q4
extraction4 <- subset(dfAnime, Rating != "R - 17+ (violence & profanity)")
nrow(extraction4)# le Resultat c'est 8462
#Q5
extraction5 <- subset(dfAnime, Rating %in% c("PG - Children","G - All Ages"))
nrow(extraction5) # le Resultat c'est 1510
# Q6
extraction6 <- subset(dfAnime, !Rating %in% c("PG - Children","G - All Ages"))
nrow(extraction6) # le Resultat c'est 8490
#Q7
extraction7 <- subset(dfAnime, Score >= 9 | Vote > 400000)
nrow(extraction7)# le Resultat c'est 496
#Les fonctions rbind() et write.table()
#Q1
dfAnime <- dfAnime[ , c("Title","Score","Vote","Ranked")]
dfManga <- dfManga[ , c("Title","Score","Vote","Ranked")]
#Q2
dfAnime$Type <- "Anime"
dfManga$Type <- "Manga"
#Q3
dfConcat <- rbind(dfManga,dfAnime)
View(dfConcat)
#Q4
write.table(dfConcat, file = "ExportTp1.csv", sep = ";", row.names = FALSE)
