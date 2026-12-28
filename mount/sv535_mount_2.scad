$fn=500;

module rcube(size=[1,1,1], r=3, center=true) {
    minkowski() {
        cube(size - [2*r, 2*r, 0], center=true);
        cylinder(r=r, h=0.01, center=true);
    }
}

//bottom plate with m6 rail for 10mm square nut
difference() { 
translate([0,-25,4/2])
 rcube([27.5,80,8], center=true);
  translate([0,-56,0]) {

    hull() {
      translate([0,25,2])cylinder(h=10, d=10.2);
      translate([0,0,2])cylinder(h=10, d=10.2);
    }
    hull() {
      translate([0,25,-5])cylinder(h=10, d=6.2);
      translate([0,0,-5])cylinder(h=10, d=6.2);
    }
  }
}

//bottom suport for the ring
translate([0,0,18/2])cube([12,30,18], center=true);

//ring without cutout
difference() {

union() {
translate([0,0,95])rcube([34,30,5], center=true);
translate([0,0,57])rotate([90,0,0])  
  difference() {
    cylinder(h=30, d=80, center=true);
    cylinder(h=30, d=70, center=true);
  }
  }

  // top m4 heated insert hole
  union() { 
  translate([10,0,65])cylinder(h=50,d=5.6);
  translate([-10,0,65])cylinder(h=50,d=5.6);
  }
  
  //translate([20,-50,10])cube([100,100,100]);
}

//AAF mounting plate
translate([0,12.5,57])rotate([90,0,0])aaf_plate();


module aaf_plate() {
// aaf plate
difference() {
    //aaf base plate
    union() {
        translate([-60,0,0])
            rcube([30,46,5], r=3);

        translate([-45,0,0])
            rcube([30,46,5], r=3);
    }
    
    //cutout for ring
    cylinder(h=30, d=80, center=true);


    translate([-91,0,0]) union(){

    // side rail for m4
    translate([40,9,0]) hull() {
        translate([-16,0,0]) cylinder(h=10, d=4.5, center=true);
        translate([7,0,0]) cylinder(h=10, d=4.5, center=true);
    }

    // side rail for m4
    translate([40,-9,0])hull() {
       translate([-16,0,0]) cylinder(h=10, d=4.5, center=true);
       translate([7,0,0]) cylinder(h=10, d=4.5, center=true);
    }
    }
}
}