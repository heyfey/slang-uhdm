module mH_h16 (output logic [7:0] o);
  parameter Q = 8'd3;
  parameter [3:0] P = Q;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
