package pk;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  localparam int L = g(1);
endpackage
module top(output int y);
  assign y = pk::L;
endmodule
