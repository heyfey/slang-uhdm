package cfg_pkg;
  parameter int IDX = 3;
  localparam logic [3:0][7:0] LUT = {8'hA1, 8'hB2, 8'hC3, 8'hD4};
endpackage
module top import cfg_pkg::*; (output logic [7:0] q);
  assign q = LUT[IDX];
endmodule
