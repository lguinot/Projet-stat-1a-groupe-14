## summary des variables que j'ai trouvé pertinentes, à voir lesquelles on garde 
 
#Which of the following are in your home ? (1=oui 2=non)
#############################

#a room of your home : 

summary(PISA_FR$ST250Q01JA)    
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.142   1.000   2.000     118 


#A computer (laptop, desktop, or tablet) that you can use for school work :

summary(PISA_FR$ST250Q02JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.077   1.000   2.000     117

#Educational Software or Apps

summary(PISA_FR$ST250Q03JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.00    1.00    1.00    1.39    2.00    2.00     188 

#Your own <cell phone> with Internet access (e.g.smartphone) :

summary(PISA_FR$ST250Q04JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.029   1.000   2.000     115


#Internet access (e.g. Wi-fi) (excluding through smartphones):

summary(PISA_FR$ST250Q05JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.046   1.000   2.000     133 
#############################

#How many of these items are there at your home ? (1=Aucun, 2=Un, 3=Deux, 4=Plus que 3)
#############################

#Cars, Vans or trucks: 

summary(PISA_FR$ST251Q01JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   2.000   3.000   2.723   3.000   4.000     133

#Rooms with a bath or shower: 

summary(PISA_FR$ST251Q03JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.00    2.00    2.00    2.49    3.00    4.00     149


#Musical instruments:

summary(PISA_FR$ST251Q06JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   2.000   1.961   3.000   4.000     159 

#Works of art :

summary(PISA_FR$ST251Q07JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   2.000   2.379   4.000   4.000     157

#############################

#How many of the following digital devices are in your home ? (1=Aucun, 2=Un ou Deux , 3=3 à 5, 4=Plus que 5, 5= je ne sais pas) 
#############################

#Televisions: 

summary(PISA_FR$ST254Q01JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   2.000   2.000   2.383   3.000   5.000     214 

#Desktop computers

summary(PISA_FR$ST254Q02JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   2.000   1.825   2.000   5.000     353 

#Laptop computers or notebooks

summary(PISA_FR$ST254Q03JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.00    2.00    2.00    2.26    3.00    5.00     314 

#Tablets

summary(PISA_FR$ST254Q04JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.00    1.00    2.00    1.89    2.00    5.00     275 

#Cell phones with Internet access 

summary(PISA_FR$ST254Q06JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   3.000   3.000   3.065   3.000   5.000     200

#############################

#Books 
############################
#How many books are there in your home ?
#(0 livre = 1, 0-10 livres = 2, 11-25 = 3, 26-100 = 4, 101-200 = 5, 201-500 = 6, >500 = 7)

summary(PISA_FR$ST255Q01JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   3.000   4.000   3.987   5.000   7.000     119 

# How many books to help with your school work ? (1 = Aucun, 2 = 1-5 , 3 = 6-10 , 4= >10 , 5= je ne sais pas)

summary(PISA_FR$ST256Q10JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   2.000   2.000   2.374   3.000   5.000     723
############################

#Niveau scolaire des parents 
############################

# cf questionnaire pisa pour repartition exact PAGE 13, de 0 à 5 
#0 étant etude superieur et 5 étant un individu qui n'a pas fini l'école primaire

#What is the highest level of schooling completed by your mother? 

summary(PISA_FR$ST005Q01JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.434   2.000   5.000     418

#What is the highest level of schooling completed by your father? 

summary(PISA_FR$ST007Q01JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.529   2.000   5.000     683 

############################


#------------What language do you speak at home most of the time?

#Réponse au questionnaire pas clair

#------------During the past four weeks, our school was vandalised, (1=oui, 2=non)

summary(PISA_FR$ST266Q01JA) 
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   2.000   2.000   1.942   2.000   2.000     388

#------------During a typical school week, on how many days do you work for pay before going to school?
# 1 = 0 day, 2 = 1 day, 3 = 2 days, 4 = 3 days, 5 = 4 days, 6 = >5days 

summary(PISA_FR$ST294Q04JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   1.000   1.448   1.000   6.000     429 


#This school year, which types of additional mathematics instruction do you participate in?
################################## 

#One-on-one tutoring with a person (1 = oui, 0 = non)

summary(PISA_FR$ST297Q01JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#0.0000  0.0000  0.0000  0.1332  0.0000  1.0000     180

#Internet or computer tutoring with a programme or application 

summary(PISA_FR$ST297Q03JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#0.0000  0.0000  0.0000  0.1222  0.0000  1.0000     180 

#Video-recorded instruction by a person 

summary(PISA_FR$ST297Q05JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#0.0000  0.0000  0.0000  0.1777  0.0000  1.0000     180 

#Small group study or practice (2 to 7 students)

summary(PISA_FR$ST297Q06JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#0.0000  0.0000  0.0000  0.1379  0.0000  1.0000     180

#Large group study or practice (8 or more students) 

summary(PISA_FR$ST297Q07JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#0.00000 0.00000 0.00000 0.07693 0.00000 1.00000     180

#I do not participate in additional mathematics instruction. 

summary(PISA_FR$ST297Q09JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#0.0000  0.0000  1.0000  0.5012  1.0000  1.0000     180 
##################################


#Participation in creative activities outside of school
##################################
#1 = Never or almost never (Jamais ou presque jamais)
#2 = About once or twice a year (Une ou deux fois par an)
#3 = About once or twice a month (Une ou deux fois par mois)
#4 = About once or twice a week (Une ou deux fois par semaine)
#5 = Every day or almost every day (Chaque jour ou presque)
#6 = Not available (Non disponible)

#Art classes/activities (e.g. painting, drawing)

summary(PISA_FR$ST338Q01JA)


#Creative writing classes/activities

summary(PISA_FR$ST338Q02JA)


#Music classes/activities (e.g. chorus, band)

summary(PISA_FR$ST338Q03JA)


#Debate club

summary(PISA_FR$ST338Q04JA)


#Dramatics, theatre classes/activities

summary(PISA_FR$ST338Q05JA)


#Publications (e.g. newspaper, yearbooks, literary magazine)

summary(PISA_FR$ST338Q06JA)


#Science club

summary(PISA_FR$ST338Q07JA)

##################################

#Family support
########################################
#1 = Never or almost never (Jamais ou presque jamais)
#2 = About once or twice a year (Une ou deux fois par an)
#3 = About once or twice a month (Une ou deux fois par mois)
#4 = About once or twice a week (Une ou deux fois par semaine)
#5 = Every day or almost every day (Chaque jour ou presque chaque jour)

#Encourage you to get good marks
#Vous encourager à obtenir de bonnes notes

summary(PISA_FR$ST300Q07JA)


#Take an interest in what you are learning at school
#S'intéresser à ce que vous apprenez à l'école

summary(PISA_FR$ST300Q08JA)


#Talk to you about your future education
#Parler avec vous de votre avenir scolaire et de vos études futures

summary(PISA_FR$ST300Q09JA)

########################################

#---I feel pressure from my family to follow a specific path after the final year of compulsory education.
# 1 = Strongly disagree, 2 = Disagree, 3 = Agree, 4 = Strongly agree

summary(PISA_FR$ST324Q05JA)
#Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#1.000   1.000   2.000   2.121   3.000   4.000    4049


#During COVID
########################################
#1 = Never (Jamais)
#2 = A few times (Quelques fois)
#3 = About once or twice a week (Une ou deux fois par semaine)
#4 = Every day or almost every day (Chaque jour ou presque)

#Real-time lessons by a private tutor on a video communication program

summary(PISA_FR$ST351Q04JA)

#Problems with finding a quiet place to study 

summary(PISA_FR$ST352Q04JA)
########################################


#During the time when your school building was closed because of
#COVID-19, how often did someone in your family do the following
#things with you?
#######################################
#1 = Never (Jamais)
#2 = A few times (Quelques fois)
#3 = About once or twice a week (Environ une ou deux fois par semaine)
#4 = Every day or almost every day (Chaque jour ou presque)


#Help you with your school work

summary(PISA_FR$ST353Q01JA)


#Ask you what you were learning
#Vous demander ce que vous appreniez

summary(PISA_FR$ST353Q02JA)


#Help you create a learning schedule
#Vous aider à établir un emploi du temps pour vos apprentissages

summary(PISA_FR$ST353Q03JA)


#Help you access learning materials online
#Vous aider à accéder aux supports pédagogiques en ligne

summary(PISA_FR$ST353Q04JA)


#Check whether you were completing your school assignments
#Vérifier si vous réalisiez vos devoirs scolaires

summary(PISA_FR$ST353Q05JA)


#Explain new content to you
#Vous expliquer de nouveaux contenus

summary(PISA_FR$ST353Q06JA)


#Help you find additional learning resources
#Vous aider à trouver des ressources pédagogiques supplémentaires

summary(PISA_FR$ST353Q07JA)


#Teach you additional topics not part of your school assignments
#Vous enseigner des sujets supplémentaires ne faisant pas partie de vos devoirs scolaires

summary(PISA_FR$ST353Q08JA)


#######################################



#j'avais sélectionne d'autre questions mais que des NA dans les réponses...


