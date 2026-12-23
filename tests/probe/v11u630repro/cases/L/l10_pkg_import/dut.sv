package pkg;
  localparam int A = 3;
endpackage
module dut import pkg::*; (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
