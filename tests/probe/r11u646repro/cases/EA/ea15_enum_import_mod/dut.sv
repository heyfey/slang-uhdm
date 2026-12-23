package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut import p::*; (input arr_t x, output logic y);
  assign y = x[0][0];
endmodule
