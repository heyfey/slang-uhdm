module mA_a15 (output logic [7:0] o);
  parameter Q = 4'd5;
  parameter P = Q;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
