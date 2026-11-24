package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
  typedef int unsigned word_t;
endpackage
module top (output logic [15:0] z);
  localparam tbl_pkg::word_t K = tbl_pkg::T2[1][0];
  assign z = K;
endmodule
