package p;
  typedef enum bit [2:0] {A, B, C} e_t;
  typedef e_t [1:0] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
