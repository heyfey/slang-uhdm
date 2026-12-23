// v11u791 grid L: l04_same_name_other_pkg
package p1;
  typedef bit [3:0] ff_t;
endpackage
package up;
  typedef p1::ff_t ff_t;
  parameter ff_t PA = 1;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
endmodule
