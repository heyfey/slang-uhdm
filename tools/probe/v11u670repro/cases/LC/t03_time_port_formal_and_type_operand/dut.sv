module sub(input time t, output int n);
  always_comb n = $bits(t);
endmodule
module top(input time t, output int n, output int m, output int k);
  function automatic int f(input time x);
    return $bits(x);
  endfunction
  sub u(.t(t), .n(n));
  assign m = f(t);
  assign k = $bits(time);
endmodule
