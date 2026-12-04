int label = 7;
module sub(output int q);
  int label;
  assign label = 3;
  assign q = label;
endmodule
module top(output int o);
  sub u(.q());
  assign o = u.label;
endmodule
