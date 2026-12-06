package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  function automatic int h(int x);
    localparam int L = g(1);
    return x + L;
  endfunction
endpackage
module top(input int i, output int y);
  localparam int M = pk::h(1);
  assign y = M + i;
endmodule
