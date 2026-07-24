uniform mat4 transform;
uniform mat4 modelview;
uniform mat3 normalMatrix;

attribute vec4 vertex;
attribute vec4 color;
//Les coordonnées de la texture
attribute vec2 texCoord;

varying vec4 vertColor; // Couleur vertex
varying vec2 vertTextCoord; // Pour envoyer la texture a NuitFragShader
varying vec3 vertPos; // Variable permettant de transmettre au NuitFrag les coord du pixel traité

void main(){
    //Permet de passer de la 3D a 2D grace a la matrice transform
    gl_Position = transform * vertex;

    vertColor = color; //Transmet la couleur a NuitFrag

    vertTextCoord = texCoord;//Transmet les coordonnées recues 

    vertPos = vertex.xyz; //On transmet les coord x,y et z a NuitFrag
}