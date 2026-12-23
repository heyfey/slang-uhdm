package tbl_pkg;
  localparam logic [1:0][31:0] W = {32'd11, 32'd22};
endpackage
module top (output logic [31:0] z);
  localparam int unsigned K = tbl_pkg::W[1];
  assign z = K;
endmodule
