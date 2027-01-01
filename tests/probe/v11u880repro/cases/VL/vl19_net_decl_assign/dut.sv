module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  wire w = g & sel;
  assign y = w;
  sub u (.S(sel));
endmodule
