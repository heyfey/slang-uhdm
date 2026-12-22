module top(output int o);
  function automatic int pick(int k = 2);
    if (k > 1) return 7;
    return 5;
  endfunction
  assign o = pick();
endmodule
