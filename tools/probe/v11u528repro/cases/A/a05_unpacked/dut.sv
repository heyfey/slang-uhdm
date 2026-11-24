package cfg_pkg;
  parameter logic [7:0] LUT [4] = '{8'h01, 8'h02, 8'h03, 8'h04};
endpackage
module top(output logic [7:0] q);
  assign q = cfg_pkg::LUT[2];
endmodule
