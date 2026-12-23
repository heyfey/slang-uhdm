package tbl_pkg;
  localparam bit [1:0][1:0][15:0] TB = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top (output logic [15:0] z);
  localparam int unsigned K = tbl_pkg::TB[1][0];
  assign z = K;
endmodule
