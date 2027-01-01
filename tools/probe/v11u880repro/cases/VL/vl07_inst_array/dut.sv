module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  assign y = g & sel;
  sub u[0:0] (.S(sel));
endmodule
