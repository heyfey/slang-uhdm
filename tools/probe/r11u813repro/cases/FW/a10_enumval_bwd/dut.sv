package b;
  localparam int K = 5;
endpackage
package a;
  typedef enum int {A0 = b::K, A1} e_t;
endpackage
module top(output int o);
  assign o = a::A1;
endmodule
