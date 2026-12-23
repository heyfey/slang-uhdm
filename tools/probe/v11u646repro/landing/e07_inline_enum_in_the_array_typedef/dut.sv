package p;
  typedef enum logic [1:0] {A, B, C} [0:2] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
