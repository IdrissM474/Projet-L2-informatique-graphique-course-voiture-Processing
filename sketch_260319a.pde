PShape cube;
PShape voiture;
PShape voitureBlue;
PShape Mcircuit;
PImage img;
boolean isNight = false;
PShader shaderNuit;
PImage textureCircuit;
int scaling ;

/***VOITURE ROUGE ***/
  //Avancement de la voiture par rapport au circuit CarVector.x (gauche = intervalle de la position de la voiture entre 2 point ) 
  //Partie droite = pas pour lequel on va calculer le bezierPoint par rapport a un point du circuit(Partie Gauche) 
  PVector CarVector = new PVector(0.0,0.0); 
  PVector currentC;// Position de la voiture en temps réel de la voiture 
  PVector currentC2D; // Position Voiutre Rouge dans la mini Map 
  float CarSpeed = 0.0; // Vitesse actuelle de la voiture Rouge 
  float CarSpeedMax = 1.0; //Vitesse Max de la voiture Rouge 
  float acceleration = 0.05; // Acceleration de la voiture Rouge 
  float friction = 0.96; // Permet de faire ralentir la voiture si on appuie sur rien (friction de l'air)
  int  idCar = floor(CarVector.x); 

/***VOITURE BLEU ***/
  PVector CarBlueVector = new PVector(0.0,0.0);
  PVector currentCBlue;//Position Voiture Bleu 
  PVector currentCBlue2D; // Position Voiutre Bleu dans la mini Map 
  float CarBlueSpeed = 0.05;
  int idCarBlue = floor(CarBlueVector.x);
  
void setup(){
  scaling = 60000;
  size(1500, 1000, P3D);
  frameRate(20);
  randomSeed(2);
  
  img = loadImage("cube.jpeg");
 shaderNuit = loadShader("/shader/NuitFragShader.glsl", "/shader/NuitVertexShader.glsl");
  //VOITURE BLEU
  voitureBlue = loadShape("carBlue.obj");
  voitureBlue.rotateX(PI);
  voitureBlue.scale(20);
  //VOITURE ROUGE
  voiture = loadShape("Car.obj");
  voiture.rotateX(PI);
  voiture.scale(20);
  
  //CUBE
  cube = myCube(1);
  cube.scale(scaling);
  
  
  //Texture du circuit
  textureCircuit = createImage(200,200,RGB);
  textureCircuit.loadPixels(); 
  
  for(int y = 0; y <200 ; y++){
    for(int x = 0 ; x<200;x++){
      
      
      int currentPixel = x+ y * 200;//Position du pixel dans le tableau 
      int routeWidth = 200;
      int center = 100;
      int left = center - routeWidth/2;
      int right = center + routeWidth/2;
      color col = color(244,random(120,180),96);
      
      //Route
      if(x>left && x<right){
        col = color(80+random(-10,10));//gris aléatoire
        if(x<left+10 || x>right-10){
          if((y/10)%2 ==0){
           col = color(255,0,0);
          }else{
           col = color(255,255,255);
         }
      }
      //Ligne Centrale
      if(abs(x-center)<2){
        if((y/15)%2 ==0){
          col = color(255);//Blanc
         }
       }
     }
     textureCircuit.pixels[currentPixel] = col;
    }
  }
  Mcircuit = myCircuit();
}
