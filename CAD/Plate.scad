$fn = 256;

ePCB = 1.6;

e1=20;
e2=49;

l=90;
L=141.5;
e=2;

lSwitch = 19.05;
lHole = 15.6;

distPCB = 5;

module rounded_rect(l, w, r){
    translate([r, r, 0])
    offset(r=r, $fn = 60) 
    square([l-(2*r), w-(2*r)]);
}

module switch(larg){
    translate([-larg/2 , -larg/2 , 0])
    linear_extrude(height = 5)rounded_rect(larg, larg, 2);
}

module plate(larg, long, z){
    linear_extrude(height = z)rounded_rect(larg, long, 2);
}

module fullPlate(){
    difference(){
        //plate
        translate([0,-139,0])plate(l,L,e);

        //Mutimedia
        for ( i = [0:1:3]) 
        translate([16.525+lSwitch*i, -24.524, -1])switch(lHole);

        //Numlock led
        translate([7 + lSwitch/2 , -24.524 - (49.276-24.524)/2, -1])cylinder(5, 1, 1);
        
        //NumLock
        for ( i = [0:1:3]) 
        translate([16.525+lSwitch*i, -49.276, -1])switch(lHole);

        //1 to 9
        for ( i = [0:1:2]) 
            for ( j = [0:1:2]) 
        translate([16.525+lSwitch*i, -68.326-lSwitch*j, -1])switch(lHole);

        //Add
        translate([73.675, -77.851-lHole/2, -1])switch(lHole);
        translate([73.675, -77.851, -1])switch(lHole);
        translate([73.675, -77.851+lHole/2, -1])switch(lHole);
        
        //Enter
        translate([73.675, -115.951-lHole/2, -1])switch(lHole);
        translate([73.675, -115.951, -1])switch(lHole);
        translate([73.675, -115.951+lHole/2, -1])switch(lHole);
        
        //0
        translate([26.05-lHole/2, -125.476, -1])switch(lHole);
        translate([26.05, -125.476, -1])switch(lHole);
        translate([26.05+lHole/2, -125.476, -1])switch(lHole);
        
        //Dot
        translate([54.625, -125.476, -1])switch(lHole);
    }
}

translate([0, 0, e2-ePCB-distPCB-e])
union(){
    color([1, 0.75, 0])translate([0, 0, ePCB+distPCB])fullPlate();

    //PCB
    color([1, 0.5, 0])translate([0,-139,0])plate(l,L,ePCB);
}



difference(){
    translate([0-3,-139-3,0])plate(l+6,L+6,e2-0.01);

    translate([0,-139,3])plate(l,L,e2-0.01);
}
