package b;
  typedef enum {E0, E1} e_t;
  localparam int K = a::X;
endpackage
package a;
  localparam int X = 4;
  localparam b::e_t P = b::E1;
endpackage
module top(output int o);
  assign o = 0;
endmodule
