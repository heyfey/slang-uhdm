module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  final $display(sel);
  assign y = g;
  sub u (.S(sel));
endmodule
