Flocon[] mesflocons = new Flocon[400];  // créer un tableau de 200 flocons

class Flocon {
    float x;  //Coordonnée X
    float y; // Coordonnée Y
    float z;  // Coordonnée Z
    
      Flocon() {                // constructeur de flocon
      x = random(0, width);    // Donne un X au hasard entre 0 et la largeur de la fenêtre
      y = 0;   // Donne un Y au hasard entre 0 et la hauteur de la fenêtre
      z = random(0, 20);      // Donne un z qui représente une sorte de profondeur virtuelle
      
     }
    
      void affiche()  // Dessine le flocon
    {
      fill(255);  // Remplit mon flocon de neige (du blanc quoi)
      noStroke();  // Pas de contour
      
      // Dégradé blanc vers noir
      // On va d'abord dessiner des ellipses les plus grandes et donc les plus noires
      // Pour ensuite dessiner des ellipses de plus en plus petites et donc de plus en plus blanches
      
      int nb_couches = 8;  // Nb de couches de dégradés, il faut garder raison sur le nombre sinon ça peut provoquer l'apocalypse
      float rayon = z;    // La taille du flocon finale
      for (int i = 8; i > 0; i--) {
        float alpha = map(i, 0, 8, 255, 0); // transparence décroissante
        float rayon_ellipse_encours = map(i,0,nb_couches,1,rayon);
        fill(255, alpha); // blanc avec alpha
        ellipse(x,y,rayon_ellipse_encours*2,rayon_ellipse_encours*2);  // affiche une ellipse "ronde" de taille 10x10 aux coordonnées x et y
      }
    }
    
       void bouge()  // Mouvement du flocon
    {
      
      y = y + map(z,0,20,1,10);  // Il descend et pis c'est tout
    }
    
       boolean endehors() {  // Retourne vrai si la coordonnées Y a dépassé le cadre
        return y > height;
        }
    
   
}

void setup()
{
  size(400,400);  // taille de la fenêtre d'affichage
 
    for(int i = 0;  i < mesflocons.length; i++) // On parcourt le tableau, et pour chaque position :
  {
    mesflocons[i] = new Flocon();  // Construit un flocon et stocke le dans le tableau

  }
  
  
  // Gif animation
  frameRate(24);
  
  
}



void draw()
{
  
   background(0);  // Le fond sera noir
   
   for( int i = 0;  i < mesflocons.length; i++) // On parcourt le tableau créé dans le setup
  {
    mesflocons[i].bouge();  // pour chaque flocon, on va le décaler vers le bas    
    mesflocons[i].affiche();  //
    
     if (mesflocons[i].endehors()) {  // si un flocon est tombé tout en bas
      mesflocons[i] = new Flocon();  // on remplace le flocon par un nouveau tout neuf
    }
     
}

// sauvegarde animation
if ( frameCount >= 24) {
    saveFrame("frames/frame-####.png");
  } 
  
 if (frameCount >= (24*10))
 {
    println("Capture terminée !");
    noLoop(); // stoppe le sketch
  }

  }
  
