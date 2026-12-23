module top(output logic [1:0] o);
  enum logic [1:0] {S0 = 2'd3, S1 = 2'd0} sv;
  assign sv = S0;
  assign o = sv;
endmodule
