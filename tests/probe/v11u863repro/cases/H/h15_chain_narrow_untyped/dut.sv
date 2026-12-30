module mH_h15 (output logic [7:0] o);
  parameter Q = 2'b10;
  parameter P = Q;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
