package P;
  function automatic int g(int i);
    int t;
    t = 6;
    return i == 0 ? 1 : t;
  endfunction
  localparam int W = g(0);
endpackage
module top(output int p);
  assign p = P::W;
endmodule
