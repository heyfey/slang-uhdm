module top(output logic [3:0] w);
  enum logic [3:0] {KA = 4'b10x0, KB = 4'b0001} [1:0] ev;
  assign ev = '0;
  assign w = (ev[0] == KA) ? 4'd1 : 4'd0;
endmodule
