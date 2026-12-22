module top(output int o, output int p);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  assign o = pick(2);
  assign p = pick(2);
endmodule
