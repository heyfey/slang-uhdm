package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top (output logic [15:0] z);
  if (1) begin : g_sel
    localparam int unsigned K = tbl_pkg::T2[1][1];
    assign z = K;
  end
endmodule
