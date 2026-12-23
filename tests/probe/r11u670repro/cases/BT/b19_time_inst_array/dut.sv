module m(output int o);
  time t;
  assign o = $bits(t);
endmodule
module top(output int o [2]);
  m u[1:0](o);
endmodule
