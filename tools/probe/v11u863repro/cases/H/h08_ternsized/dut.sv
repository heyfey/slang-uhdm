module mH_h08 (output logic [7:0] o);
  parameter P = 1'b1 ? 3'd4 : 3'd2;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
