package p1;
  function automatic int f(int x);
    return x + 1;
  endfunction
endpackage
package p2;
  function automatic int f(int x);
    return x + 2;
  endfunction
endpackage
module top(output int o);
  import p2::*;
  if (1) begin : g
    always_comb o = f(3);
  end
endmodule
