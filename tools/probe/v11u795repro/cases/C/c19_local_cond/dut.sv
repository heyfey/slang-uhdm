module top(output int o);
  function automatic int pick(int k);
    int t;
    t = 5;
    if (t > 3) return 7;
    return 6;
  endfunction
  assign o = pick(1);
endmodule
