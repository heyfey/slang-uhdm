module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output reg y);
  always @* y = g & sel;
  sub u (.S(sel));
endmodule
