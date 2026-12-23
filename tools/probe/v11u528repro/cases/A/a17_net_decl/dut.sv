package cfg_pkg;
  parameter logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top(output logic [7:0] q);
  wire [7:0] w = cfg_pkg::LUT[1];
  assign q = w;
endmodule
