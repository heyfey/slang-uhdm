// v11u791 grid H: a parameter typed by a typedef, the typedef in a package
package q;
  typedef bit [3:0] ff_t;
endpackage
module top;
  import q::*;
  parameter ff_t PA = 1;
endmodule
