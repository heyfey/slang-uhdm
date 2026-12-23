// the name appears only as a named port connection of a child instance
int label = 5;
module sub(input int label);
  initial $display(label);
endmodule
module top;
  int v = 1;
  sub u(.label(v));
endmodule
