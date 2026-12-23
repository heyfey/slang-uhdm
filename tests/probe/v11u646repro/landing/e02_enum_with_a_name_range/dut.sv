package p;
  typedef enum logic [1:0] {A[3]} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
