package cfg_pkg;
  parameter [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top(output logic [7:0] q);
  assign q = cfg_pkg::LUT[1];
endmodule
