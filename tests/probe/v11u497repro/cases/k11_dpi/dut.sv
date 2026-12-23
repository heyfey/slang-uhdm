module dut(input int a, output int y, output int z);
  import "DPI-C" function int c_f(input int x);
  function automatic int g(int x);
    int t;
    t = 5;
    return c_f(t) + x;
  endfunction
  assign y = c_f(a);
  assign z = g(a);
endmodule
