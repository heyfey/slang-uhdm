package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
  localparam int unsigned K = T2[1][0];
endpackage
module top (output logic [15:0] z);
  assign z = tbl_pkg::K;
endmodule
