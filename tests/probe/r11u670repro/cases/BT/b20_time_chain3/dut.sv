module c(output int o);
  time t;
  assign o = $bits(t);
endmodule
module b(output int o);
  c u(o);
endmodule
module a(output int o);
  b u(o);
endmodule
module top(output int o);
  a u(o);
endmodule
