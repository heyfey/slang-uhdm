package cfg_pkg;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top(output logic [3:0] q, output logic [15:0] r);
  assign q = cfg_pkg::LUT[2][3:0];
  assign r = cfg_pkg::LUT[1:0];
endmodule
