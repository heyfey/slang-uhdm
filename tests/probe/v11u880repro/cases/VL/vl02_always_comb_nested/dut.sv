module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output reg y);
  always_comb begin if (g) y = sel; else y = 0; end
  sub u (.S(sel));
endmodule
