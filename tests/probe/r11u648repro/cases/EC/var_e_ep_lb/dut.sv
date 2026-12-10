package p;
  typedef enum logic [1:0] {A, B} e;
  typedef logic [1:0] t;
endpackage
package q;
  typedef enum logic [2:0] {K0, K1, K2, K3} k_e;
endpackage
module dut import q::*; #(parameter int N = 4) (
  input logic [9:0] b, output logic [9:0] o);
  p::e
    [K3+1:0] a;
  assign a = b;
  assign o = a;
endmodule
