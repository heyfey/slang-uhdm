package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  wire arr_t w;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
