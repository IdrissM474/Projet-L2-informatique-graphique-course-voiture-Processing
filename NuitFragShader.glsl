#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif

//La texture du vertex envoyé par processing pris en charge
uniform sampler2D texture;
uniform int UsingTexture;

uniform vec3 CarPharePosG; //Position de la voiture pour les phares à gauche
uniform vec3 CarPharePosD;//Position de la voiture pour les phares à droite
uniform vec3 CarDir;//Vecteur de la voiture pour déterminer les pixels éclairé 

//Le type varying est pour dire que c'esu une valeur recu par NuitVertexShader
varying vec4 vertColor;
varying vec2 vertTextCoord;
varying vec3 vertPos;

void main(){
    vec4 textColor ;
    //Evite de mettre en noir les voiture qui n'ont pas de texture 
    if(UsingTexture == 1 ){
        //On récupère la couleur de la texture du vertex (sinon prend un vertex soit blanc ou noir ) 
       textColor = texture2D(texture,vertTextCoord) * vertColor; //applique la texture
    }
    else{
        textColor = vertColor;//garde couleur brute du vertex 
    }

    //La couleur est à 9% de son intensité initiale
    vec3 finalColor = textColor.rgb *0.09;
    
    //Calcule pour savoir si le pixel fait partie du spotLight de Gauche
    vec3 lightVec1 = vertPos - CarPharePosG; //vecteur qui relie le phare au pixel
    float distanceG = length(lightVec1);

    //Si le pixel n'est pas sous la voiture 
    if(distanceG >0.0 && distanceG <2000.0){
        //Normalization permettant comparer juste la direction sans distance qui influence(Permet donc Produit scalaire)
        vec3 lightVecNormalize = lightVec1/distanceG;//Direction du phare vers le pixel

        //Produit scalaire ( dot() ) pour savoir si le pixel est dans l'axe de la voiture
        float spotEffect1 = dot(lightVecNormalize,CarDir);//1.0 dans l'axe , 0 perpendiculaire et -1.0 point dérière la voiture
        if(spotEffect1 > 0.989){

            vec3 spotLightColor1 = vec3(1.0,0.95,0.8);
            finalColor += textColor.rgb*spotLightColor1;

        } 

    }

    //Calcule pour savoir si le pixel fait partie du spotLight de Droite

    vec3 lightVec2 = vertPos - CarPharePosD; //vecteur du phare vers le pixel 
    float distanceD = length(lightVec2);

    //Si le pixel n'est pas sous la voiture 
    if(distanceD >0.0 && distanceD <2000.0){
        //Normalization permettant comparer juste la direction sans distance qui influence(Permet donc Produit scaleire)
        vec3 lightVecNormalize2 = lightVec2/distanceD;

        //Produit scalaire ( dot() ) pour savoir si le pixel est dans l'axe de la voiture
        float spotEffect2 = dot(lightVecNormalize2,CarDir);
        if(spotEffect2 > 0.989){

            vec3 spotLightColor2 = vec3(1.0,0.95,0.8);
            finalColor += textColor.rgb*spotLightColor2;

        } 

    }
    //On envoi finalColor
    //Convertit en vec4 car gl_... est vec4 donc ajoute alpha de textColor
    gl_FragColor = vec4(finalColor,textColor.a);

}