package p;
  typedef enum logic [1:0] {A, B} e;
  typedef logic [1:0] t;
endpackage
package q;
  typedef enum int {K0, K1, K2, K3} k_e;
endpackage
module dut import q::*; #(parameter int N = 4) (
  output p::e
    [K3+1:0] a,
  input logic [9:0] b);
  assign a = b;
endmodule
