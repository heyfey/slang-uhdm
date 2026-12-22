module top(output int o, output int p);
  function automatic int pick(int k, output int q);
    q = 1;
    if (k > 1) return 7;
    return 6;
  endfunction
  int t;
  always_comb o = pick(2, t);
  assign p = t;
endmodule
