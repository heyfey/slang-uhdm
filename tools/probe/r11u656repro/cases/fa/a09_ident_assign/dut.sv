package p;
  function automatic int f(bit [31:0] n);
    return n;
  endfunction
  function automatic int g(int x);
    int y;
    y = f(x + 1);
    return y;
  endfunction
endpackage
module top;
  import p::*;
  logic [7:0] v;
endmodule
