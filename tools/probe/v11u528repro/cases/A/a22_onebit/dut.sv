package cfg_pkg;
  parameter logic [3:0][1:0] LUT = 8'b10_01_11_00;
endpackage
module top(output logic [1:0] q, output logic b);
  assign q = cfg_pkg::LUT[2];
  assign b = cfg_pkg::LUT[2][1];
endmodule
