module mB_bs04 (output logic [7:0] o);
  parameter P = 3'b101;
  parameter Q = 3'd1;
  logic [P:Q] q;
  assign o = 8'd0;
endmodule
