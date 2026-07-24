 ArrayList<PVector> circuit = new ArrayList<>();
 float steps = 1.0;
 float pas =0.01;
 float CircuitSize = 20;
PShape myCircuit(){

  //Créaion circuit  
  circuit.add(new PVector(2,3,0));
  //circuit.add(new PVector(2,2.29));
  circuit.add(new PVector(2.13,1.49,0));
  circuit.add(new PVector(2.71,0.92,0.5));
  circuit.add(new PVector(3.47,1.47,1.5));
  //circuit.add(new PVector(4.06,2.17));
  circuit.add(new PVector(4.86,2.89,2.0));
  circuit.add(new PVector(5.9,3.58,2.0));
  circuit.add(new PVector(6.64,3.07,1.0));
  //circuit.add(new PVector(7.39,2.53));
  circuit.add(new PVector(8.2,1.87,0));
  circuit.add(new PVector(9.03,1.28,0));
  circuit.add(new PVector(9.93,1.57,0.5));
  //circuit.add(new PVector(10.44,2.43));
  circuit.add(new PVector(10.54,3.7,1.0));
  //circuit.add(new PVector(10.48,4.64));
  circuit.add(new PVector(9.92,5.43,0.5));
  circuit.add(new PVector(8.81,5.72,0));
  circuit.add(new PVector(7.69,5.83,0));
  //circuit.add(new PVector(6.25,5.87));
  circuit.add(new PVector(5.01,5.87,0));
  circuit.add(new PVector(3.52,5.88,0));
  circuit.add(new PVector(2.12,5.8,0));
  //circuit.add(new PVector(1.93,4.84));
  circuit.add(new PVector(2,4,0));
  
  
  for(int i = 0 ; i<circuit.size();i++){
    PVector p = PVector.mult(circuit.get(i),30);
    circuit.set(i,p);
  }
  currentC = circuit.get(0); 
  currentC2D = circuit.get(0);
  
  currentCBlue = circuit.get(0);
  currentCBlue2D =circuit.get(0);
  //Faire une PShape qui contient tt les segments 
  PShape shape0 = createShape(GROUP);
  for(int i = 0 ; i<circuit.size();i++){
    PVector p1 = circuit.get(i %circuit.size());
    PVector p2 = circuit.get((i+1) %circuit.size() );
    PVector p3 = circuit.get((i+2)%circuit.size());
    PVector p4 = circuit.get((i+3)%circuit.size());
    
    //Création segment p1 vers p3 (tg1) et segment p2 vers p4 (tg2)
    PVector tg1 = (new PVector(p3.x-p1.x,p3.y-p1.y,p3.z-p1.z)).setMag(10);
    PVector tg2 = (new PVector(p2.x-p4.x,p2.y-p4.y,p2.z-p4.z)).setMag(10);
    //Création point de controle pour p2 (c2) et p3 (c3)
   PVector c2 = PVector.add(p2,tg1);
    PVector c3 = PVector.add(p3,tg2);
    
    PShape seg = createShape();
   
    seg.scale(CircuitSize);
    seg.beginShape(QUAD_STRIP);
    
    seg.strokeWeight(0.001);
    seg.noStroke();
    seg.texture(textureCircuit);
  
    for(float j = 0 ; j<steps;j+=pas){
      float x = bezierPoint(p2.x,c2.x,c3.x,p3.x,j);
      float y = bezierPoint(p2.y,c2.y,c3.y,p3.y,j);
      float z = bezierPoint(p2.z,c2.z,c3.z,p3.z,j);
      
      float x1 = bezierPoint(p2.x,c2.x,c3.x,p3.x,j+pas);
      float y1 = bezierPoint(p2.y,c2.y,c3.y,p3.y,j+pas);
      float z1 = bezierPoint(p2.z,c2.z,c3.z,p3.z,j+pas);
      
      //Vecteur directeur des point de bézierPoint 
      PVector vectDir = new PVector(x1-x,y1-y); //(-b,a)
      //Vecteur normal du vecteur directeur
      PVector normal = new PVector(vectDir.y,-1*vectDir.x).setMag(5);
      
      seg.vertex(x1+normal.x,-z1,y1+normal.y,0,200*j);
      seg.vertex(x1-normal.x,-z1,y1-normal.y,200,200*j); 
    }
    shape0.addChild(seg);
    seg.endShape(); 
  } 
  return shape0;
}
