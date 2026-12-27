module leaf(output w);
  assign w = 1;
endmodule
module sub(output o);
  leaf bit();
  assign o = 0;
endmodule
module top(output o);
  sub u();
  assign o = u.bit.w;
endmodule
