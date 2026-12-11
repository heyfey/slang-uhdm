module sub(output int unsigned o);
  initial o = $coverage_get_max(1, 2, $root);
endmodule
module top(output int unsigned a, output int unsigned b);
  for (genvar i = 0; i < 3; i++) begin : g
    int unsigned v;
    initial v = $coverage_control(1, 2, 3, $root);
  end
  sub u1(.o(a));
  sub u2(.o(b));
endmodule
