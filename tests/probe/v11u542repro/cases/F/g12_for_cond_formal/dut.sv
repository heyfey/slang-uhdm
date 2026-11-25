function automatic int f(input int n, input int b);
  int r;
  r = 0;
  for (int i = 0; i < n; i++) r = r + b;
  return r;
endfunction
module dut (input int a, input int b, output int o);
  assign o = f(a, b);
endmodule
