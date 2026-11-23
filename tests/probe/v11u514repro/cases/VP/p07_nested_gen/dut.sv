package p;
  function automatic int f(int x);
    return x + 1;
  endfunction
endpackage
module top(output int o);
  import p::*;
  if (1) begin : g
    if (1) begin : h
      always_comb o = f(3);
    end
  end
endmodule
