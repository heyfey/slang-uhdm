package P;
  function automatic int g(int i);
    return i == 0 ? 1 : 2 * g(i - 1);
  endfunction
  localparam int Z = g(3);
endpackage
module top(output int o);
  assign o = P::Z;
endmodule
