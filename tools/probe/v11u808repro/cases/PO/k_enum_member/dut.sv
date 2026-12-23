package b;
  parameter int B = a::E1;
endpackage
package a;
  typedef enum int {E0, E1} e_t;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
