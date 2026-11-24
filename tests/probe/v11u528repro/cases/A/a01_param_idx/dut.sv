package cfg_pkg;
  parameter int IDX = 2;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top(output logic [7:0] q, r);
  assign q = cfg_pkg::LUT[cfg_pkg::IDX];
  assign r = cfg_pkg::LUT[cfg_pkg::IDX - 1];
endmodule
