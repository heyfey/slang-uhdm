module top(output int o);
  function automatic int pick(int k);
    k = k + 5;
    if (k > 3) return 7;
    return 6;
  endfunction
  assign o = pick(1);
endmodule
