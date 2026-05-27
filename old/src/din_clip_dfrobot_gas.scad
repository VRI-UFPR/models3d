//-------------------------------------------------------------------
// title: DIN clip
// author: OK1HRA, Felipe Bombardelli
// license: Creative Commons BY-SA
// URL: http://remoteqth.com/3d-din-rail-mount-clip.php
// revision: 0.1
// format: OpenSCAD
//-------------------------------------------------------------------
// HowTo:
// After open change inputs parameters and press F5
// .STL export press F6 and menu /Design/Export as STL...
//----------------- Input parameter ---------------------------------


base = 3;
distance = 20;   // Second mount screw distance
maofrancesa = 5;
identation = 3;
$fn=50;
width = 6.5; 
screw = 1.35;      // radius
expand = 1;      // 0-x
long = 45;

module din(){
	difference() {
		union() {
			hull() {
				translate([15+expand,long-2,0]) {cylinder(h=width, r=2, center=false);}
                translate([12+expand,37.5,0]) {cube([5,1,width], center=false);}
                translate([12+expand,long-1,0]) {cube([1,1,width], center=false);}
            }
			hull() {
				translate([16+expand,35.7,0]) {cylinder(h=width, r=1, center=false);}
                translate([14.2+expand,37.5,0]) {cube([2.8,1,width], center=false);}
            }
			hull() {
				translate([18.5+expand,0.5,0]) {cylinder(h=width, r=0.5, center=false);}
				translate([14.5+expand,3.8,0]) {cylinder(h=width, r=0.3, center=false);}
				translate([14.2+expand,0,0]) {cube([1,1,width], center=false);}
			}
			cube([3.5,4,width], center=false);
            cube([15+expand,2,width], center=false);
			hull() {
				translate([12+expand,4,0]) {cylinder(h=width, r=1, center=false);}
                translate([0,3,0]) {cube([1,1,width], center=false);}
                translate([0,long-1,0]) {cube([13+expand,1,width], center=false);}
            }
			
            translate([-identation,base,0]) {cube([identation+1,7,width], center=false);}

        }
        translate([3.5,2.5,-1]) {cylinder(h=width+2, r=0.5, center=false);}
        
        // aretation
        translate([9+expand,-1,width/2]) rotate([-90,0,0]) {
            cylinder(h=7, r=screw, center=false);
        }
        translate([6.15+expand,5,-1]) {cube([5.7,3.9,width+2], center=false);}
        
        
        // 1. Primeiro Furo para montar o parafuso
        translate([-1-identation,base+3.5,width/2]) rotate([0,90,0]) {
            cylinder(h=4+expand+identation, r=screw, center=false);
        }
		
        // Economizar material
        translate([3,base+maofrancesa+9,-1]) {cube([7.0,28-base,width+2], center=false);}
        
        // translate([3,11,-1]) {cube([7.0,16.5,width+2], center=false);}
    }
}



module din_vertical() {
    
    din();
    

    difference() {
        union() {
            translate([0,base,width]) cube([7,7,distance]);
            translate([-identation,base,distance]) cube([identation,7,width]);
        }
        translate([-1-identation,base+3.5,distance+width/2]) rotate([0,90,0])
            cylinder(h=4+expand+identation, r=screw*1.05, center=false);
    }
    
    // Mao francesa embaixo para impressao
    hull() {
        translate([0,base,distance]) cube([0.1,7,0.1]);
        translate([-identation,base,distance]) cube([0.1,7,0.1]);
        translate([0,base,width+distance-width-3]) cube([0.1,7,0.1]);
    }
    
    
    // Mao francesa lateral
    hull() {
        translate([0,base+7-1,distance+width-1]) cube([7,1,1]);
        translate([0,base+7,width]) cube([7,1,1]);
        translate([0,base+7+maofrancesa,width]) cube([7,1,0.1]);
    }
        
    // Suporte
    translate([-identation,24,0]) cube([identation,10,width]);
    
}


din_vertical();