module c;
  time t;
endmodule
module top(output int a);
  c u();
  assign a = $bits(u.t);
endmodule
