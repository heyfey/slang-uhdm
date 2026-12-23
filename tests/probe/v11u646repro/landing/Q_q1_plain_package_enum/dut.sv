package p;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
