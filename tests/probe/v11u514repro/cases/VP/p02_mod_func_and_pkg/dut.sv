package p;
  function automatic int f(int x);
    return x + 1;
  endfunction
endpackage
module top(output int o);
  function automatic int f(int x);
    return x + 5;
  endfunction
  if (1) begin : g
    always_comb o = f(3);
  end
endmodule
