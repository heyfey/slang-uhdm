module top(output int o);
  function automatic int pick(int k);
    if (k > 0 && k < 5) return 7;
    return 5;
  endfunction
  assign o = pick(2);
endmodule
