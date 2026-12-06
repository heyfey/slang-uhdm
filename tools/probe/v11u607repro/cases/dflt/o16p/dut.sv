package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  int v = g(1);
endpackage
module top(input int i, output int y);
  assign y = pk::v + i;
endmodule
