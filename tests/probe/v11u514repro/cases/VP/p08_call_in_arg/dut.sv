package p;
  function automatic int f(int x);
    return x + 1;
  endfunction
  function automatic int h(int x);
    return x * 2;
  endfunction
endpackage
module top(output int o);
  import p::*;
  if (1) begin : g
    always_comb o = h(f(3));
  end
endmodule
