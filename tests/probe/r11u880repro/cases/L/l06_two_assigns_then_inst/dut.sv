module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y, output z);
  assign y = g & sel;
  assign z = g | sel;
  sub u (.S(sel));
endmodule
