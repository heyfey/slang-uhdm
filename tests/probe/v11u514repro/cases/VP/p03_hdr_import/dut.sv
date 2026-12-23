package p;
  function automatic int f(int x);
    return x + 1;
  endfunction
endpackage
module top import p::*; (output int o);
  if (1) begin : g
    always_comb o = f(3);
  end
endmodule
