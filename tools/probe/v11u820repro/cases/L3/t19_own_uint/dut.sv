package P;
  function automatic int g(int i);
    return i == 0 ? 1 : 2;
  endfunction
  localparam int unsigned W = g(0);
endpackage
module top(output int p);
  assign p = P::W;
endmodule
