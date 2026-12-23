package tbl_pkg;
  localparam logic [1:0][1:0][47:0] T3 = {48'd3, 48'd5, 48'd6, 48'h1_0000_0007};
endpackage
module top (output logic [31:0] z);
  localparam int unsigned K = tbl_pkg::T3[0][0];
  assign z = K;
endmodule
