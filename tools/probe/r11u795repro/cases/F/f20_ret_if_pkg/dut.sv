package p;
  function automatic int f(int n);
    if (n > 1) return 7;
    return 5;
  endfunction
endpackage
module top(output int o);
  assign o = p::f(2);
endmodule
