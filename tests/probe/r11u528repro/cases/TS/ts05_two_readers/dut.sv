package pkg;
  localparam logic [1:0][1:0][15:0] T2 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top (output logic [15:0] z, y);
  localparam int unsigned K = pkg::T2[1][1];
  localparam int unsigned J = pkg::T2[0][0];
  assign z = K;
  assign y = J;
endmodule
