package a;
  localparam b::e_t P = b::E1;
endpackage
package b;
  import a::*;
  typedef enum {E0, E1} e_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
