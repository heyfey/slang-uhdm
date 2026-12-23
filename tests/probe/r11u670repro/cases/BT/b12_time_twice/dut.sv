module m(output int o);
  time t;
  assign o = $bits(t);
endmodule
module top(output int o1, output int o2);
  m u1(o1);
  m u2(o2);
endmodule
