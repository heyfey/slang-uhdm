package cfg_pkg;
  parameter logic [3:0][7:0] BASE = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
  parameter logic [3:0][7:0] LUT = BASE;
endpackage
module top(output logic [7:0] q);
  assign q = cfg_pkg::LUT[0];
endmodule
