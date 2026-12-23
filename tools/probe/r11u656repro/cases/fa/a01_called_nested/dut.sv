package p;
  function automatic int f(bit [31:0] n);
    return n;
  endfunction
  function automatic int g(int x);
    return f(f(x / 8) + 1);
  endfunction
  localparam int W = g(64);
endpackage
module top;
  import p::*;
  logic [W-1:0] v;
endmodule
