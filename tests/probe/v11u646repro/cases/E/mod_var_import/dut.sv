package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(input logic x, output logic y);
  import p::*;
  arr_t v;
  assign v = '0;
  assign y = v[0][0];
endmodule
