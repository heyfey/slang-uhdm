package cfg_pkg;
  parameter logic [0:1][0:2][3:0] LUT = {4'h1, 4'h2, 4'h3, 4'h4, 4'h5, 4'h6};
endpackage
module top(output logic [3:0] q, output logic [11:0] r);
  assign q = cfg_pkg::LUT[1][2];
  assign r = cfg_pkg::LUT[0];
endmodule
