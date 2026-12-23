package tbl_pkg;
  typedef logic [15:0] half_t;
  localparam half_t [1:0][1:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top (output logic [15:0] z);
  localparam int unsigned K = tbl_pkg::T2[1][0];
  assign z = K;
endmodule
