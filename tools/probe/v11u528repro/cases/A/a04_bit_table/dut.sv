package cfg_pkg;
  parameter bit [3:0][7:0] LUT = {8'h01, 8'h02, 8'h03, 8'h04};
endpackage
module top(output logic [7:0] q);
  assign q = cfg_pkg::LUT[3];
endmodule
