package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [3:0] arr2_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
