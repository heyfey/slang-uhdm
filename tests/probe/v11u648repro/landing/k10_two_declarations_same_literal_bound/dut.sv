package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  p::t [3:0] v;
  p::t [3:0] w;
  assign v = a;
  assign w = v;
  assign b = w;
endmodule
