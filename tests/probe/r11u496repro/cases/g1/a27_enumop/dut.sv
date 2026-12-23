package p1;
  typedef enum logic [1:0] { A = 2'h1, B = 2'h2 } e_t;
  parameter logic [3:0] X = {A, B};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
