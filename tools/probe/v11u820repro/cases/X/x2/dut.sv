package P;
  function automatic int g(int i);
    return i == 0 ? 1 : 2;
  endfunction
  localparam int Z = g(3);
  localparam int W = g(0);
endpackage
module top(output int o, output int p);
  assign o = P::Z;
  assign p = P::W;
endmodule
