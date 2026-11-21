`define FIVE 5
module dut(input int a, output int y, output int z);
  function automatic int f(int x);
    int t;
    t = `FIVE;
    return t + x;
  endfunction
  function automatic int g(int x);
    int u;
    u = `FIVE;
    return u + x;
  endfunction
  assign y = f(a);
  always_comb z = g(a);
endmodule
