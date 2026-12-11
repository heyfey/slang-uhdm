module c;
  time t;
endmodule
module top(output int a);
  c u();
  time t;
  assign a = $bits(u.t);
endmodule
