package p;
  function automatic int f(int x);
    return x + 1;
  endfunction
endpackage
module m(output int o);
  import p::*;
  if (1) begin : g
    always_comb o = f(3);
  end
endmodule
module top;
  int a, b;
  m u1(a);
  m u2(b);
endmodule
