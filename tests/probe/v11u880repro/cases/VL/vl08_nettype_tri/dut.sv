`default_nettype tri
module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  assign y = g & sel;
  sub u (.S(sel));
endmodule
`default_nettype wire
