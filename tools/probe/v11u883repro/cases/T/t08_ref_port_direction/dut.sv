module sub(ref logic [3:0] r);
  initial r = 4'h5;
endmodule
module top;
  logic [3:0] v;
  sub u(.r(v));
endmodule
