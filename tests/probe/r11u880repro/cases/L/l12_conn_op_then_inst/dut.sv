module sub (output S);
  assign S = 1'b1;
endmodule
module snk (input A);
endmodule
module m (input g, output y);
  assign y = g;
  snk v (.A(g & sel));
  sub u (.S(sel));
endmodule
