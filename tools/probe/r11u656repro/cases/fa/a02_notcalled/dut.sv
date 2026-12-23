package p;
  function automatic int f(bit [31:0] n);
    return n;
  endfunction
  function automatic int g(int x);
    return f(f(x / 8) + 1);
  endfunction
endpackage
module top;
  import p::*;
  logic [7:0] v;
endmodule
