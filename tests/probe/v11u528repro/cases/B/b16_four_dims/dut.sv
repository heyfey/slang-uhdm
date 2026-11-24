package tbl_pkg;
  localparam logic [1:0][1:0][1:0][7:0] T4 = {8'd1, 8'd2, 8'd3, 8'd4, 8'd5, 8'd6, 8'd7, 8'd8};
endpackage
module top (output logic [7:0] z, output logic [15:0] y);
  localparam int unsigned K = tbl_pkg::T4[1][0][1];
  localparam int unsigned J = tbl_pkg::T4[0][1];
  assign z = K;
  assign y = J;
endmodule
