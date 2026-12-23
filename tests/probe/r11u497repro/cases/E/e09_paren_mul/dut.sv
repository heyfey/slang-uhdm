module dut(input int a, input logic c, output int y);
  int o;
  assign o = a;
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  assign y = (f(a) * 2) + 1;
endmodule
