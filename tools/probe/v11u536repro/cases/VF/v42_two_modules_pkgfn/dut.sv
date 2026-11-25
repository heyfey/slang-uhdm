package pk;
  function automatic int g(int x);
    localparam int M = 3;
    int r;
    r = x + M;
    return r;
  endfunction
endpackage
module m1(output int o); assign o = pk::g(1); endmodule
module top(output int o, p); m1 u(o); assign p = pk::g(2); endmodule
