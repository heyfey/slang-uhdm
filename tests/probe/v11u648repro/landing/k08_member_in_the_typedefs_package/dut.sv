package p;
  typedef logic [1:0] t;
  typedef struct packed {
    t [3:0] m;
  } s;
endpackage
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  p::s v;
  assign v = a;
  assign b = v;
endmodule
