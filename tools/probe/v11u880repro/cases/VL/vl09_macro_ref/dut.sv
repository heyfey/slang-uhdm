`define SEL sel
module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output y);
  assign y = g & `SEL;
  sub u (.S(sel));
endmodule
