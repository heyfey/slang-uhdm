package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
interface cfg_if;
  localparam int unsigned K = tbl_pkg::T2[1][0];
  logic [15:0] v;
  assign v = K;
endinterface
module top (output logic [15:0] z);
  cfg_if u_if();
  assign z = u_if.v;
endmodule
