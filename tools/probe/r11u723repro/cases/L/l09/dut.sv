package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  parameter e_t [1:0] Info = '{A, C};
endpackage
module dut import p::*; (input logic [1:0] d, output logic x);
  assign x = Info[d[0]][0];
endmodule
