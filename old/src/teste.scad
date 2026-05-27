


/**
* An edge (or line) between 2 nodes
*/
module line(start, end, d, fn=4) {
  hull() {
    node(start,d, fn);
    node(end,d, fn);
  }      
}

/**
* A single node which is connected by edges
*/

module node(pos, d, fn=4) {
  if (pos[0]!=undef && pos[1] != undef && pos[2] != undef){ 
    translate(pos) sphere(d=d, $fn = fn);    
  }
}

module springSine(length=20, width=10, windings=3, steps=50, wireDiameter=1.7, fn=4){
    dx = length / (90 * windings);
    for(i = [steps : steps : 360 * windings]){
        x0 = (i-steps) * dx;
        y0 = sin(i-steps) * width/2;
        x = i * dx;
        y = sin(i) * width/2;        
        line([x0,y0,0],[x,y,0],d=wireDiameter,fn=fn);        
    }
}


springSine(10,10,2,30,1.5,4);