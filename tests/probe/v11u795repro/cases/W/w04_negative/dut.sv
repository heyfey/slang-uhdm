module top(output int o);
  function automatic int pick(int k);
    if (k > 1) return -3;
    return 5;
  endfunction
  assign o = pick(2);
endmodule
