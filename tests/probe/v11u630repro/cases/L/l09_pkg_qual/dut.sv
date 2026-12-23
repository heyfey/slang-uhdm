package pkg;
  parameter [3:0] A = 3;
endpackage
module dut (output logic [127:0] w);
  assign w = {pkg::A, 1'b0};
endmodule
