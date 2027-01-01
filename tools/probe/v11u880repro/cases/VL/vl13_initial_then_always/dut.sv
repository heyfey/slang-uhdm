module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output reg y);
  initial y = 0;
  always @(g) y = g ^ sel;
  assign w = sel;
  sub u (.S(sel));
endmodule
