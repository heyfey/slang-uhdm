module c(output int a);
  assign a = $bits(top.t);
endmodule
module top(output int a);
  time t;
  c u(.a(a));
endmodule
