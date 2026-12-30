module mH_h17 (output logic [7:0] o);
  parameter Q = '0;
  parameter [3:0] P = Q + 2;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
