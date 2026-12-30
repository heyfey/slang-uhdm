module mH_h18 (output logic [7:0] o);
  parameter R = 1'b1;
  parameter Q = R;
  parameter [3:0] P = Q;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
