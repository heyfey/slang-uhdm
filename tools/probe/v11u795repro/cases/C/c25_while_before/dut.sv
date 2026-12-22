module top(output int o);
  function automatic int pick(int k);
    while (k < 3) k = k + 1;
    if (k > 2) return 7;
    return 6;
  endfunction
  assign o = pick(1);
endmodule
