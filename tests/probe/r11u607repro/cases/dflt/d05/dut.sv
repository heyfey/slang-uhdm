package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
endpackage
module top(input int i, output int y);
  assign y = pk::g(i);
endmodule
