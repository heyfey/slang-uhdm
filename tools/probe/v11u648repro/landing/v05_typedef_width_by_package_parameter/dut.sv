package p;
  parameter int W = 2;
  typedef logic [W-1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  p::t [N-1:0] v;
  assign v = a;
  assign b = v;
endmodule
