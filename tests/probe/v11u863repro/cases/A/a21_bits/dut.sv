module mA_a21 (output logic [7:0] o);
  parameter P = $bits(logic [3:0]);
  logic [P:0] q;
  assign o = 8'd0;
endmodule
