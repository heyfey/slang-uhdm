package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
endpackage
module top(input int i, output int y);
  import pk::*;
  assign y = g(i);
endmodule
module other(input int i, output int y);
  import pk::*;
  assign y = g(i, 1);
endmodule
