module sub;
  parameter real P = 1.5;
  if (P > 1.0) begin : g
    wire w;
  end
endmodule
module top;
  sub #(.P(0.5)) u();
endmodule
