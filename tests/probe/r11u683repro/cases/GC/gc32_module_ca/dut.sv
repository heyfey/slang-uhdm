package p;
  typedef struct packed { integer a; integer b; } c_t;
  parameter c_t D = '{a: 0, b: 3};
endpackage
module dut import p::*; #(parameter c_t T = D) (input logic [3:0] x, output logic y);
  assign y = (x == T.a);
endmodule
