PShape myCube(int taille_cube ){
    PShape shape0 = createShape();
    shape0.beginShape(QUADS);
    shape0.noStroke();
    shape0.texture(img);
    
    shape0.vertex(0,0,0,1./4*img.width,1./3 *img.height);
    shape0.vertex(taille_cube,0,0,1./2*img.width,1./3*img.height);
    shape0.vertex(taille_cube,taille_cube,0,1./2*img.width,2./3*img.height);
    shape0.vertex(0,taille_cube,0,1./4*img.width,2./3*img.height);
     
    //FACE GAUCHE
    shape0.vertex(0,0,0,1./4*img.width,1./3 *img.height);
    shape0.vertex(0,0,taille_cube,0,1./3*img.height);
    shape0.vertex(0,taille_cube,taille_cube,0,2./3*img.height);
    shape0.vertex(0,taille_cube,1./4*img.width,2./3*img.height);
  
  
     //FACE DROIT 
     shape0.vertex(taille_cube,0,0,1./2*img.width,1./3*img.height);
     shape0.vertex(taille_cube,0,taille_cube, 3./4*img.width,1./3*img.height);
     shape0.vertex(taille_cube,taille_cube,taille_cube,3./4*img.width,2./3*img.height);
     shape0.vertex( taille_cube,taille_cube,0,1./2*img.width,2./3*img.height);
   
    //Face Haut
     shape0.vertex(0,0,0,1./4*img.width,1./3*img.height);
     shape0.vertex(0,0,taille_cube,1./4*img.width,0);
     shape0.vertex(taille_cube,0,taille_cube,1./2*img.width,0);
     shape0.vertex(taille_cube,0,0,1./2*img.width,1./3*img.height);
   
     //Face Bas
     shape0.vertex(0,taille_cube*0.51,0,1./4*img.width,2./3*img.height);
     shape0.vertex(0,taille_cube*0.51,taille_cube,1./4*img.width,img.height);
     shape0.vertex(taille_cube,taille_cube*0.51,taille_cube,1./2*img.width,img.height);
     shape0.vertex(taille_cube,taille_cube*0.51,0,1./2*img.width,2./3*img.height);
    
    
     //Face 
     shape0.vertex(0,0,taille_cube,img.width,1./3*img.height);
     shape0.vertex(0,taille_cube,taille_cube,img.width,2./3*img.height);
     shape0.vertex(taille_cube,taille_cube,taille_cube,3./4 * img.width,2./3*img.height);
     shape0.vertex(taille_cube,0,taille_cube,3./4*img.width,1./3*img.height);
   
   shape0.endShape();
   return shape0;
    
}
