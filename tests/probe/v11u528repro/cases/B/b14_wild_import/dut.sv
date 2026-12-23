package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top import tbl_pkg::*; (output logic [15:0] z);
  localparam int unsigned K = T2[1][0];
  assign z = K;
endmodule
