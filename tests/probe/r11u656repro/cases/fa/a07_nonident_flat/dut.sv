package p;
  function automatic int f(bit [31:0] n);
    int r;
    r = n + 2;
    return r;
  endfunction
  function automatic int g(int x);
    return f(x + 1);
  endfunction
endpackage
module top;
  import p::*;
  logic [7:0] v;
endmodule
