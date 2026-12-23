package cfg_pkg;
  parameter logic signed [3:0][7:0] LUT = {8'sd1, -8'sd2, 8'sd3, -8'sd4};
endpackage
module top(output logic [7:0] q);
  assign q = cfg_pkg::LUT[1];
endmodule
