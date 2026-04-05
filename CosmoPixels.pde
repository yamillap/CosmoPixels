//Global variables
//PImage vars to hold the planets texture image
//PShape vars that create a 3D sphere using the texture


PImage mars;
PShape marsP;

PImage earth;
PShape earthP;


PImage jupiter;
PShape jupiterP;

//tracks which planet is being shown by updating val
int val = 0;



void setup(){

    //size is set up to process 3D rendering
    size(600,600,P3D);
    pixelDensity(1);

    //black background
    background(0,0,0);
    
    //load the images
    // no stroke with high and smooth resolution
    //createShape to create the 3D sphere
    //setTexture to set the sphere to the textured image
    noStroke();
    sphereDetail(150,100);
    mars = loadImage("mars.png");
    marsP = createShape(SPHERE, 112);
    marsP.setTexture(mars);

    earth = loadImage("earth.jpg");
    earthP = createShape(SPHERE, 112);
    earthP.setTexture(earth);

    jupiter = loadImage("jupiter.jpg");
    jupiterP = createShape(SPHERE, 112);
    jupiterP.setTexture(jupiter);


}

void draw(){

    
    //create small stars
    circle((int(random(width))),int(random(height)),1); 
    fill(color(255, random(220, 255), random(100, 180))); 

    
    //val = 0, mars
    //val = 1, earth
    //val = 2, jupiter
    

    //if val is 0, show the planet mars

    if (val == 0){

        //sphere is centered
        translate(width/2, height/2, 0);

        //planet rotates based on mouse position
        //0.05 means how sensitive the rotation is (smaller value means easier rotation)
        rotateX(mouseY * 0.05);
        rotateY(mouseX * 0.05);

        //sets normal coordinates from 0-1 values for the texture
        textureMode(NORMAL);

        //rotate on a angle
        rotate(PI/4.0);

        //rotate on the y-axis a bit slow
        rotateY(frameCount * 0.02);

        //draws the 3D shape
        shape(marsP);



    //if val is 1, show the planet earth

    }
    else if(val == 1){
        
        translate(width/2, height/2, 0);
        rotateX(mouseY * 0.05);
        rotateY(mouseX * 0.05);
        textureMode(NORMAL);
        rotate(PI/4.0);
        rotateY(frameCount * 0.02);
        shape(earthP);
    }

    //if val is 2, show the planet mars

    else if (val == 2) {
        translate(width/2, height/2, 0);
        rotateX(mouseY * 0.05);
        rotateY(mouseX * 0.05);
        textureMode(NORMAL);
        rotateY(frameCount * 0.02);
        shape(jupiterP);
    }

}

//switches planets by updating the val variable 
//which are used in the if and else statements in the draw function
void mousePressed(){

    if (val == 0){
        val = 1;
    }
    else if(val == 1){
        val = 2;
    }
    else{
        val = 0;
    }
}











