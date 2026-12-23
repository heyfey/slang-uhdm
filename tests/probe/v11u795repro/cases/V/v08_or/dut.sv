module top(output int o);
  function automatic int pick(int k);
    if (k == 1 || k == 2) return 7;
    return 5;
  endfunction
  assign o = pick(2);
endmodule
