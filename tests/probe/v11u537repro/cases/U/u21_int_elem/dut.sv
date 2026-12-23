module top #(parameter int R = 3) (input int a, output int o);
  int m [R:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
