int u;
module sub(output int q); assign q = 1; endmodule
module top(output int o);
  sub u(.q(o));
endmodule
