module top(output int o);
  function automatic int pick(int k);
    if (k > 0) k = 0;
    if (k > 0) return 7;
    return 6;
  endfunction
  assign o = pick(1);
endmodule
