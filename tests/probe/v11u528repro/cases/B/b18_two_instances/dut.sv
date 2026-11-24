package tbl_pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module leaf #(parameter int R = 0) (output logic [15:0] z);
  localparam int unsigned K = tbl_pkg::T2[R][1];
  assign z = K;
endmodule
module top (output logic [15:0] z0, z1);
  leaf #(.R(0)) u0(.z(z0));
  leaf #(.R(1)) u1(.z(z1));
endmodule
