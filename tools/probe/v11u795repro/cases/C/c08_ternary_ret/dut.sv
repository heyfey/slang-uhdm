module top(output int o);
  function automatic int pick(int k);
    if (k > 0) return k > 1 ? 7 : 6;
    return 5;
  endfunction
  assign o = pick(2);
endmodule
