// v11u791 grid H: a parameter typed by a typedef, the typedef in the module
package q;
endpackage
module top;
  import q::*;
  typedef bit [3:0] ff_t;
  parameter ff_t PA = 1;
endmodule
