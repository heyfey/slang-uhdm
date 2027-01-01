module sub (output S);
  assign S = 1'b1;
endmodule
module mid (input g, output y);
  assign y = g & sel;
  sub u (.S(sel));
endmodule
module m (input g, output y);
  mid k (.g(g), .y(y));
endmodule
