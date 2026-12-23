package pkg;
  localparam logic [3:0][15:0] T1 = {16'd3, 16'd5, 16'd6, 16'd7};
endpackage
module top (output logic [15:0] z);
  localparam int unsigned K = pkg::T1[2];
  assign z = K;
endmodule
