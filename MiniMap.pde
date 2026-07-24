
/*** hauteur et largeur : Dimension de mon rectangle en haut a gauche
    points :  Mon Circuit
    currentC et currentCB : position des deux Voitures
***/
void MiniMap(int hauteur,int largeur,PVector currentC , PVector currentCB ){
  hint(DISABLE_DEPTH_TEST);//Permet de désactiver la 3D car map en 2D
  camera();
  noLights();
  //resetShader();
  
  int sizeCar = 8; //Taille reprèsentation des voitures sur la map 
  
  pushMatrix();
  //Dessine le rectangle qui va contenir le circuit et voiture
  translate(15,15);
  fill(230,230,230);
  stroke(100,100,100);
  rect(0,0,largeur,hauteur);
  translate(largeur/2 -20 ,hauteur/2+50); //Pour Placer le circuit correctement  dans le rectangle 
  noFill();
  
  strokeWeight(6); // Epaisseur du circuit 
  beginShape();
  
  for(int i =0 ; i <circuit.size();i++){
    
      PVector p1 = circuit.get(i %circuit.size());
      PVector p2 = circuit.get((i+1) %circuit.size() );
      PVector p3 = circuit.get((i+2)%circuit.size());
      PVector p4 = circuit.get((i+3)%circuit.size());
    
    //Création segment p1 vers p3 (tg1) et segment p2 vers p4 (tg2)
      PVector tg1 = (new PVector(p3.x-p1.x,p3.y-p1.y)).setMag(10);
      PVector tg2 = (new PVector(p2.x-p4.x,p2.y-p4.y)).setMag(10);
    //Création point de controle pour p2 (c2) et p3 (c3)
     PVector c2 = PVector.add(p2,tg1);
     PVector c3 = PVector.add(p3,tg2);
   
   for(float j = 0 ; j<steps;j+=pas){
     
      float x = bezierPoint(p2.x,c2.x,c3.x,p3.x,j);
      float y = bezierPoint(p2.y,c2.y,c3.y,p3.y,j);
     
      float mapX = map(x,0,350,-0.65*largeur,0.65*largeur);
      float mapY = map(y,0,350,-0.65*hauteur,0.65*hauteur);
      
      vertex(mapX,mapY);
      
    
    }
  }
  endShape();
  /***===========================PLACEMENT VOITURES DANS LA MINI MAP===============================***/ 
  pushMatrix();
  stroke(255,0,0);
  float mapCarX = map(currentC2D.x,0,350,-0.65*largeur,0.65*largeur);
  float mapCarY = map(currentC2D.y,0,350,-0.65*hauteur,0.65*hauteur);
  translate(mapCarX,mapCarY);
  sphere(sizeCar);
  popMatrix();
  
  pushMatrix();
  stroke(0,0,255);
  float mapCarBX = map(currentCBlue2D.x,0,350,-0.65*largeur,0.65*largeur);
  float mapCarBY = map(currentCBlue2D.y,0,350,-0.65*hauteur,0.65*hauteur);
  translate(mapCarBX,mapCarBY);
  sphere(sizeCar);
  popMatrix();
  
  popMatrix();
  
  hint(ENABLE_DEPTH_TEST); // Réactivation de la 3D
}
