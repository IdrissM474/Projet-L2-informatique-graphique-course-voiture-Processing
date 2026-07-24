void draw(){
  background(0);
  
  //Centre de mon cube
  float centerX = scaling/2.0;
  float centerY = scaling/2.0;
  float centerZ = scaling/2.0;
  float PosiYCircuit = centerY+480; // Eviter un conflit surr l'axe Y du sol et du circuit 
  float fov = PI/3.0;
  
  
/***==================================FONCTIONNEMENT DEPLACEMENT VOITURE ROUGE et Calcule de ses Coord==================================***/ 
    //Recalcule les points de bézier pour avoir position de la voiture
    PVector p1 = circuit.get((idCar +circuit.size()-1) %circuit.size());
    PVector p2 = circuit.get(idCar %circuit.size());
    PVector p3 = circuit.get((idCar+1)%circuit.size());
    PVector p4 = circuit.get((idCar+2)%circuit.size());
   
    //Création segment p1 vers p3 (tg1) et segment p2 vers p4 (tg2)
    PVector tg1 = (new PVector(p3.x-p1.x,p3.y-p1.y,p3.z-p1.z)).setMag(10);
    PVector tg2 = (new PVector(p2.x-p4.x,p2.y-p4.y,p2.z-p4.z)).setMag(10);
    //Création point de controle pour p2 (c2) et p3 (c3)
    PVector c2 = PVector.add(p2,tg1);
    PVector c3 = PVector.add(p3,tg2);
    
    /**Calcule du pas  similaire a bezierPoint mais en fonction de la position de voiture 
     Le pas du segment entre les points p2 (position voiture) et p3 , floor() = partie entière
    Permet de savoir ou est la voiture et donc de modifié currentC
     Distance entre un point du circuit et la position actuelle de la voiture **/
    float j = CarVector.x - floor(CarVector.x); 
    
    float x = bezierPoint(p2.x,c2.x,c3.x,p3.x,j);
    float y = bezierPoint(p2.y,c2.y,c3.y,p3.y,j);
    float z = bezierPoint(p2.z,c2.z,c3.z,p3.z,j);
    
    float x1 = bezierPoint(p2.x,c2.x,c3.x,p3.x,j+CarSpeed);
    float y1 = bezierPoint(p2.y,c2.y,c3.y,p3.y,j+CarSpeed);
    
    // Vecteur normal va permettre le déplacement sur la gauche et la droite
    PVector normal = new PVector(y1-y,-1*(x1-x)).setMag(5);  
    
    //Calcule de la tangente pour avoir la direction vers laquelle orientée la voiture 
    float tx = bezierTangent(p2.x,c2.x,c3.x,p3.x,j);
    float ty = bezierTangent(p2.y,c2.y,c3.y,p3.y,j);
    float tz = bezierTangent(p2.z,c2.z,c3.z,p3.z,j);
    
    //Calcule de l'angle de la tangente avec la fonction arctan (permet de calculer l'angle d'un vecteur) pour axe Y
    float angleV = atan2(ty,tx);
    //Calcule de l'angle de la tangente avec la fonction arctan pour axe Z
    /*** tz : vitesse à laquelle on monte sur l'axe Z
        HorizontalSpeed : vitesse à laquelle on avance sur la route
    ***/
    float anglePente = atan2(tz,sqrt(tx*tx+ty*ty));
    
    currentC = PVector.mult(new PVector(x,y + (CarVector.y *(normal.y/2))),20);// Obligé mult car tout le circuit scale(20)
    currentC2D = new PVector(x,y);
    float currentCarHeight = -z*20;
    CarVector.add(new PVector(CarSpeed,0));//Ajoute la vitesse au coordonnée x pour faire avancer la voiture 
    CarSpeed *= friction; //Diminution progressivement de la vitesse friction de l'air
    idCar = floor(CarVector.x)%circuit.size();//identifiant du point sur laquelle se trouve la voiture 
    
/***==================================PLACEMENT CAMERA==================================***/
    //Place la Camera en fonction de la position de la voiture 
    float altitudeSol = PosiYCircuit-2*voiture.height + currentCarHeight; //Elève un peu la cam de la voiture
    float champsVisionVoiture = 300; //Distance devant la voiture qu'on regarde 
    float distanceCam = 150;//Distance derrière la voiture de la cam 
    float hauteurCam = 80;//Hauteur au dessus du sol de la cam 
    
    /*** Cas d'une Pente Incliné de route -90deg et 90 deg :
    Hypo : DistanceCam 
      Partie Horizontale : distanceCam*cos(anglePente) (cos = adjacent(hypo * cos(angle)) donne partie plat)
      Partie Verticale : distanceCam*sin(anglePente) (sin = opposé(hypo * sin(angle)) donne la hauteur)
    ***/
      
    /*** Definition des coordonnées de l'oeil ( on soustrait par cos et sin pour respectivement avoir la distance sur l'axe X et sur l'axe Y ),
     la position de la camera ***/
    //Camera doit etre dérrière la voiture
    //Permet de reculer horizontalement (moins si pente raide)
    //Plus on monte plus la cam se rapproche et plus on descend plus la cam recule
    
    float eyeX = (currentC.x) - cos(angleV)*distanceCam*cos(anglePente); //Utilise cos(...Pente) sur X et Z 
    float eyeZ = (currentC.y) - sin(angleV) * distanceCam*cos(anglePente);//Car réduit la distance horizontale totale
    
    //Permet de monter verticalement (selon la pente)
    float eyeY = altitudeSol -  hauteurCam +sin(anglePente)*distanceCam;//sin augmente alors plus eyeY augmente et caméra diminue
    
    
    //Définition des coordonnées du point ou regarde la camera point devant la camera 
    float camVisionX = (currentC.x) + cos(angleV)*champsVisionVoiture *cos(anglePente);
    //Plus sin augmente plus alors route monte et donc cible a regarder plus haute et Y inversé 
    float camVisionY = altitudeSol - hauteurCam -sin(anglePente)*champsVisionVoiture;
    float camVisionZ = (currentC.y) + sin(angleV) * champsVisionVoiture*cos(anglePente);
    
    perspective(fov, float(width)/float(height), 10.0, centerZ*10.0); 
    //(Erreur avec coordonnée voiture)Met l'oeil et la position dans le meme repère avec la position de la voiture (centerX+ currentC.x,centerY,CenterZ+currentC.y)
    camera(centerX+eyeX,eyeY,centerZ+eyeZ //L'oeil dérière la voiture 
    ,centerX+camVisionX ,camVisionY,centerZ+camVisionZ // cible : devant la voiture 
    ,0,1,0);
    /***==================================GESTION DE SHADER==================================***/  
    if(isNight){
      shader(shaderNuit);
      shaderNuit.set("UsingTexture",1);
      float space = 15.0; //Ecart entre les spotLight
      float norme = sqrt(tx*tx+ty*ty+tz*tz);//Normalize car veut juste la direction et longeur aussi aléatoire
      //Direction de la voiture dans laquelle elle avance
      float dirX = tx/norme;
      float dirY = ty/norme;
      float dirZ = tz/norme;
    //Place les phare devant la voiture et en les écartant grace a space  centre des phares
      float phareX = currentC.x+dirX*space;
      float phareZ = currentC.y+dirY*space;
      float phareY = currentCarHeight;
      //On envoi les position des deux phares séparer 
      shaderNuit.set("CarPharePosD",phareX-dirY*space,phareY,phareZ+dirX*space);
      shaderNuit.set("CarPharePosG",phareX+dirY*space,phareY,phareZ-dirX*space);
      shaderNuit.set("CarDir" , dirX,-dirZ,dirY);
    }
    else{
      resetShader();
    }   
    
/***==================================FONCTIONNEMENT DEPLACEMENT VOITURE BLEU et Calcule de ses Coord ==================================***/  
    //Recalcule les points de bézier pour avoir position de la voiture Bleu
    PVector pB1 = circuit.get((idCarBlue +circuit.size()-1) %circuit.size());
    PVector pB2 = circuit.get(idCarBlue %circuit.size());
    PVector pB3 = circuit.get((idCarBlue+1)%circuit.size());
    PVector pB4 = circuit.get((idCarBlue+2)%circuit.size());
   
    //Création segment pB1 vers pB3 (tgB1) et segment pB2 vers pB4 (tgB2)
    PVector tgB1 = (new PVector(pB3.x-pB1.x,pB3.y-pB1.y,pB3.z-pB1.z)).setMag(10);
    PVector tgB2 = (new PVector(pB2.x-pB4.x,pB2.y-pB4.y,pB2.z-pB4.z)).setMag(10);
    //Création point de controle pour p2 (c2) et p3 (c3)
    PVector cB2 = PVector.add(pB2,tgB1);
    PVector cB3 = PVector.add(pB3,tgB2);
    
    /**Calcule du pas  similaire a bezierPoint mais en fonction de la position de voiture 
     Le pas du segment entre les points p2 (position voiture Bleu) et p3 , floor() = partie entière
    Distance entre un point du circuit et la position actuelle de la voiture
    Permet de savoir ou est la voiture et donc de modifié currentC **/
    float jB = CarBlueVector.x - floor(CarBlueVector.x); 
    
    float xB = bezierPoint(pB2.x,cB2.x,cB3.x,pB3.x,jB);
    float yB = bezierPoint(pB2.y,cB2.y,cB3.y,pB3.y,jB);
    float zB = bezierPoint(pB2.z,cB2.z,cB3.z,pB3.z,jB);
     
    
    
    //Calcule de la tangente pour avoir la direction vers laquelle orientée la voiture 
    float tBx = bezierTangent(pB2.x,cB2.x,cB3.x,pB3.x,jB);
    float tBy = bezierTangent(pB2.y,cB2.y,cB3.y,pB3.y,jB);
    float tBz = bezierTangent(pB2.z,cB2.z,cB3.z,pB3.z,jB);
    
    //Calcule de l'angle de la tangente avec la fonction arctan, orienté la camera et la voiture 
    float angleVB = atan2(tBy,tBx);
    //Calcule de l'angle de l'inclinaison pour les pente 
    float anglePenteB = atan2(tBz,sqrt(tBx*tBx+tBy*tBy));
    currentCBlue = PVector.mult(new PVector(xB,yB),20);// Obligé mult car tout le circuit scale(20)
    currentCBlue2D = new PVector(xB,yB); 
    float currentCarBlueHeight = -zB*20;
    CarBlueVector.add(new PVector(CarBlueSpeed,0));//Ajoute la vitesse au coordonnée x pour faire avancer la voiture 
    idCarBlue = floor(CarBlueVector.x)%circuit.size();//identifiant du point sur laquelle se trouve la voiture 
   
  /***==================================PLACEMENT CIRCUIT, VOITURES, CUBE ==================================***/
    //Mise en place du circuit et de la voiture
    shape(cube,0,0);
    pushMatrix();
    translate(centerX, PosiYCircuit , centerZ ); 
    shape(Mcircuit);
    pushMatrix();
    translate(currentCBlue.x,currentCarBlueHeight,currentCBlue.y);
    rotateY(-angleVB -PI/2);
    rotateX(-anglePenteB);
    shaderNuit.set("UsingTexture",0);
    shape(voitureBlue);
    popMatrix();
    //Affichage de la voiture on place la voiture a sa position initiale 
    translate(currentC.x  , currentCarHeight , currentC.y);
    //Rotate la voiture sur l'axe Y pour quelle s'aligne avec la tangente 
    rotateY(-angleV -PI/2);
    rotateX(-anglePente);
    shaderNuit.set("UsingTexture",0);
    shape(voiture);
    popMatrix();

   /***==================================PLACEMENT MINI MAP==================================***/
   MiniMap(250,500,currentC2D,currentCBlue2D);
    
}

//Fonction permettant de faire bouger la voiture 
void keyPressed(){
  if(keyCode == UP && CarSpeed + acceleration <= CarSpeedMax ){
    CarSpeed += acceleration;
  }
  else if(keyCode == DOWN &&  CarSpeed - acceleration >= 0.0){
     CarSpeed -= acceleration;
  } 
  else if(key == 'n'||key=='N'){
    isNight = !isNight;
    println("Mode Nuit : " +isNight);
  }
  else if (keyCode == RIGHT && CarVector.y-0.2 >= -1.0){
    CarVector = new PVector(CarVector.x,CarVector.y -0.2);
  }
  else if (keyCode == LEFT && CarVector.y +0.2 <= 1.0){
    CarVector = new PVector(CarVector.x,CarVector.y +0.2);
  }
  else if(key =='r' || key == 'R'){
    CarVector = new PVector(CarVector.x,0);
  }
  
}
