module top(output o);
  enum logic [6:0] { E = 7'h33 } v;
  if (1) begin : g
    assign o = E[0];
  end
endmodule
