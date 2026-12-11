module c;
  logic [7:0] t;
endmodule
module top(output int a);
  c u();
  assign a = $bits(u.t);
endmodule
