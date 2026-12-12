float zoomX, zoomY, zoom;
float cameraOrigin;
float cameraOffsetX = 0;
float cameraOffsetY = 0;
//float easing;

void house() {
    float mainRoomX = 1600; 
    float mainRoomY = 2160;
    //
    float bathroomX = 2880; 
    float bathroomY = mainRoomY;
    //
    //Grenze des hauses
    float borderLeft = 1080;
    float borderRight = 3240;
    float borderTop = 1440;
    float borderBottom = 2880;
    /*
    float centerX = (borderLeft + borderRight)/2;
    float centerY = (borderTop + borderBottom)/2;
    */
    //
    if (loadingLayer == null && keyPressed) {
        houseControls(bathroomX - mainRoomX, bathroomY - mainRoomY);
    }
    cameraOrigin = 0;
    
    zoom = .9*min(width / (borderRight - borderLeft), height / (borderBottom - borderTop));
    pushMatrix();
    translate(width/2, height/2);
    scale(zoom);
    translate(-(mainRoomX + cameraOffsetX), -(mainRoomY + cameraOffsetY));;

    imageMode(CORNER);
    image(house, 0, 0);
    pet.display();
    popMatrix();
}
