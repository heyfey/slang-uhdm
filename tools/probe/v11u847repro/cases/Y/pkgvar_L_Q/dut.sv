package pk;
  typedef logic t_t;
endpackage
package pk2;
  pk::t_t dv;
endpackage
module top;
  import pk2::*;
  initial dv = dv;
endmodule
